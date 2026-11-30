# Generated Code Do Not Modify
# package org.allbinary.logic.system.security.licensing
use v6.d;
need JR;
need java::lang::Object;
my $jci_ClientInformationFactory;

class org::allbinary::logic::system::security::licensing::ClientInformationFactory is java::lang::Object {

    submethod TWEAK() { $jci_ClientInformationFactory or org::allbinary::logic::system::security::licensing::ClientInformationFactory.jclinit; }

    method jclinit() {
        return if $jci_ClientInformationFactory;
        $jci_ClientInformationFactory = True;
    }

    method initFields_ClientInformationFactory() {
        self;
    }

    method jinit_ClientInformationFactory_0() {
        self.jinit_Object_0();
        self.initFields_ClientInformationFactory();
        self;
    }
    method getInstance_0() {
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $logUtil.putF_3($commonStrings.jf_NOT_IMPLEMENTED, self, $commonStrings.jf_GET_INSTANCE);
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        return JR.c('org::allbinary::logic::system::security::licensing::ClientInformation').new.jinit_ClientInformation_4($stringUtil.jf_NULL_STRING, $stringUtil.jf_NULL_STRING, $stringUtil.jf_NULL_STRING, $stringUtil.jf_NULL_STRING);
    }
}


JR.register('org::allbinary::logic::system::security::licensing::ClientInformationFactory', org::allbinary::logic::system::security::licensing::ClientInformationFactory);

