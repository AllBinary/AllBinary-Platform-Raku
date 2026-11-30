# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
need org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface;
my $jci_EmailInterface;

role org::allbinary::logic::communication::smtp::EmailInterface does org::allbinary::data::tree::dom::DomNodeInterface does org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface {
}

class org::allbinary::logic::communication::smtp::EmailInterface_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_EmailInterface;
        $jci_EmailInterface = True;
    }
    
    
    
}


JR.register('org::allbinary::logic::communication::smtp::EmailInterface', org::allbinary::logic::communication::smtp::EmailInterface);
JR.register('org::allbinary::logic::communication::smtp::EmailInterface_jstatics', org::allbinary::logic::communication::smtp::EmailInterface_jstatics);
#jdeclare: getDebugInfo_0 getMimeMessage_0 log_0

