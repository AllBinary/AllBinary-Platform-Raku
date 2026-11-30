# Generated Code Do Not Modify
# package org.allbinary.logic.communication.xmlrpc
use v6.d;
need JR;
need java::lang::Object;
my $jci_XmlRpcAbeClient;
my $jsf_XmlRpcAbeClient__isOnline = True;

class org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_remoteMethod is rw = Any;
    has $.jf_clientInfo is rw = Any;
    has $.jf_client is rw = Any;
    has $.jf_server is rw = 0;
    has $.jf_start is rw = 0;
    has $.jf_maxServers is rw = 0;
    has $.jf_isDone is rw = False;
    has $.jf_START_SERVER is rw = Any;
    has $.jf_TRYING is rw = Any;
    has $.jf_SEP is rw = Any;
    has $.jf_CLIENT_INFO is rw = Any;
    has $.jf_RESULT is rw = Any;
    has $.jf_INVALID is rw = Any;
    has $.jf_EXCEPTION_IN_CLIENT is rw = Any;
    has $.jf_SERVER_REPORTED_ERROR is rw = Any;
    has $.jf_UNKNOWN_ERROR is rw = Any;
    has $.jf_TRYING_OTHER_SERVERS is rw = Any;
    has $.jf_HOST_NOT_RESOLVED_MSG is rw = Any;
    has $.jf_HOST_NOT_RESOLVED is rw = Any;
    has $.jf_myRandomFactory is rw = Any;

    submethod TWEAK() { $jci_XmlRpcAbeClient or org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient.jclinit; }

    method jclinit() {
        return if $jci_XmlRpcAbeClient;
        $jci_XmlRpcAbeClient = True;
    }
    method jsget_isOnline() is rw { $jci_XmlRpcAbeClient or org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient.jclinit; $jsf_XmlRpcAbeClient__isOnline }

    method initFields_XmlRpcAbeClient() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_client = JR.c('org::apache::xmlrpc::NullXmlRpcHandler').jsget_NULL_XML_RPC_HANDLER;
        $!jf_START_SERVER = 'Start With Server #';
        $!jf_TRYING = 'Trying Server #';
        $!jf_SEP = JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP;
        $!jf_CLIENT_INFO = "Client Info: \n";
        $!jf_RESULT = (JR.s(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_RESULT_) ~ JR.s(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE));
        $!jf_INVALID = 'License data is Invalid Trying Other Servers';
        $!jf_EXCEPTION_IN_CLIENT = 'Exception in client';
        $!jf_SERVER_REPORTED_ERROR = 'Server reported error';
        $!jf_UNKNOWN_ERROR = 'Unknown License Retrieval Failure';
        $!jf_TRYING_OTHER_SERVERS = 'IOException Trying Other Servers';
        $!jf_HOST_NOT_RESOLVED_MSG = 'Not Trying Again Since Host Unresolved';
        $!jf_HOST_NOT_RESOLVED = 'Host is unresolved';
        $!jf_myRandomFactory = JR.c('org::allbinary::game::rand::MyRandomFactory').getInstance_0();
        self;
    }
    method jinit_XmlRpcAbeClient_2($clientInfo is copy, $remoteMethod is copy) {
        self.jinit_Object_0();
        self.initFields_XmlRpcAbeClient();
        $!jf_remoteMethod = $remoteMethod;
        $!jf_clientInfo = $clientInfo;
        if (($clientInfo.getNumberOfLicenseServers_0() > 1)) {
            $!jf_maxServers = JR.i32($clientInfo.getNumberOfLicenseServers_0() - 2);
            $!jf_start = JR.i32($!jf_myRandomFactory.getAbsoluteNextInt_1($!jf_maxServers) + 1);
        } elsif (($clientInfo.getNumberOfLicenseServers_0() == 1)) {
            $!jf_maxServers = 0;
            $!jf_start = 0;
        }
        $!jf_isDone = False;
        $!jf_server = $!jf_start;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_START_SERVER);
        $stringBuffer.appendint_1(self.getServer_0());
        $stringBuffer.append_1($!jf_SEP);
        $stringBuffer.append_1($clientInfo.getLicenseServer_1(self.getServer_0()));
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self;
    }
    method get_1($anyType is copy) {
        JR.c('org::allbinary::logic::communication::log::ForcedLogUtil').log_2($!jf_commonStrings.jf_NOT_IMPLEMENTED, self);
        return JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
    }
    method tryAnother_1($anyType is copy) {
        if ((self.getServer_0() < self.getMaxServers_0())) {
            self.setServer_1(JR.i32(self.getServer_0() + 1));
        } else {
            self.setServer_1(0);
        }
        if (((self.getServer_0() != self.getStart_0()) && (!self.isIsDone_0()))) {
            return self.get_1($anyType);
        } else {
            self.setIsDone_1(True);
        }
        JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Tried All Servers But Still Failed'));
    }
    method getClientInfo_0() {
        return $!jf_clientInfo;
    }
    method getClient_0() {
        return $!jf_client;
    }
    method setClient_1($client is copy) {
        $!jf_client = $client;
    }
    method getServer_0() {
        return $!jf_server;
    }
    method setServer_1($server is copy) {
        $!jf_server = $server;
    }
    method getStart_0() {
        return $!jf_start;
    }
    method setStart_1($start is copy) {
        $!jf_start = $start;
    }
    method getMaxServers_0() {
        return $!jf_maxServers;
    }
    method setMaxServers_1($maxServers is copy) {
        $!jf_maxServers = $maxServers;
    }
    method isIsDone_0() {
        return $!jf_isDone;
    }
    method setIsDone_1($isDone is copy) {
        $!jf_isDone = $isDone;
    }
    method getRemoteMethod_0() {
        return $!jf_remoteMethod;
    }
}


JR.register('org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient', org::allbinary::logic::communication::xmlrpc::XmlRpcAbeClient);

