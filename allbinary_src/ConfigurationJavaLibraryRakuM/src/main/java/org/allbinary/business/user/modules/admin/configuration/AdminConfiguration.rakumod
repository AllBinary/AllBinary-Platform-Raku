# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.configuration
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface;
my $jci_AdminConfiguration;

class org::allbinary::business::user::modules::admin::configuration::AdminConfiguration is java::lang::Object does org::allbinary::business::user::modules::admin::configuration::AdminConfigurationInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_contextConfigurationInterface is rw = Any;

    submethod TWEAK() { $jci_AdminConfiguration or org::allbinary::business::user::modules::admin::configuration::AdminConfiguration.jclinit; }

    method jclinit() {
        return if $jci_AdminConfiguration;
        $jci_AdminConfiguration = True;
    }

    method initFields_AdminConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AdminConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_AdminConfiguration();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        $!jf_contextConfigurationInterface = JR.c('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory').getInstance_0().getInstance_1(JR.c('org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData').jsget_CONTEXTNAME);
        self;
    }
    multi method jinit_AdminConfiguration_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_AdminConfiguration();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.getFormData_1(JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($request).toHashMap_0());
        self;
    }
    multi method jinit_AdminConfiguration_1($storeHashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_AdminConfiguration();
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        self.getFormData_1($storeHashMap);
        self;
    }
    method getFormData_1($storeHashMap is copy) {
        $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'getFormData');
        self.setContextConfigurationInterface_1(JR.c('org::allbinary::business::context::configuration::ContextConfiguration').new.jinit_ContextConfiguration_1($storeHashMap));
    }
    method write_0() {
        my $contextConfigurationDomDocumentMapping = JR.c('org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping').new.jinit_ContextConfigurationDomDocumentMapping_1(self.getContextConfigurationInterface_0());
        my $cryptFileWriter = JR.c('org::allbinary::logic::control::crypt::file::CryptFileWriter').new.jinit_CryptFileWriter_2(JR.c('org::allbinary::business::context::configuration::ContextConfigurationData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::business::context::configuration::ContextConfigurationData').getInstance_0().jf_ENCRYPTED_EXTENSION);
        $cryptFileWriter.write_2(JR.c('org::allbinary::business::context::configuration::ContextConfigurationPathUtil').getAbPath_1(JR.c('org::allbinary::business::user::modules::admin::configuration::AdminConfigurationData').jsget_CONTEXTNAME), $contextConfigurationDomDocumentMapping.toXmlDoc_0());
    }
    method getContextConfigurationInterface_0() {
        return $!jf_contextConfigurationInterface;
    }
    method setContextConfigurationInterface_1($contextConfigurationInterface is copy) {
        $!jf_contextConfigurationInterface = $contextConfigurationInterface;
    }
}


JR.register('org::allbinary::business::user::modules::admin::configuration::AdminConfiguration', org::allbinary::business::user::modules::admin::configuration::AdminConfiguration);

