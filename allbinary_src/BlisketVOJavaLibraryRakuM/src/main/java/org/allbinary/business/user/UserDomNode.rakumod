# Generated Code Do Not Modify
# package org.allbinary.business.user
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_UserDomNode;

class org::allbinary::business::user::UserDomNode is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_dataMappingInterface is rw = Any;

    submethod TWEAK() { $jci_UserDomNode or org::allbinary::business::user::UserDomNode.jclinit; }

    method jclinit() {
        return if $jci_UserDomNode;
        $jci_UserDomNode = True;
    }

    method initFields_UserDomNode() {
        self;
    }
    method jinit_UserDomNode_1($dataMappingInterface is copy) {
        self.jinit_Object_0();
        self.initFields_UserDomNode();
        $!jf_dataMappingInterface = $dataMappingInterface;
        self;
    }
    method toXmlNode_1($document is copy) {
        my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        my $hashMap = $!jf_dataMappingInterface.toHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $EMPTY_STRING);
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENCRYPTION, $EMPTY_STRING);
        $hashMap.put_2(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD, $EMPTY_STRING);
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::business::user::UserData').jsget_NAME, $hashMap);
    }
    method toXmlDoc_0() {
        return Any;
    }
    method view_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::user::UserDomNode', org::allbinary::business::user::UserDomNode);

