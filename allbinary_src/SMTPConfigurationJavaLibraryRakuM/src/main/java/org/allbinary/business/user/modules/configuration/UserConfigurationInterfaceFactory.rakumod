# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_UserConfigurationInterfaceFactory;
my $jsf_UserConfigurationInterfaceFactory__configurationName = 'DefaultUserConfiguration';

class org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory is java::lang::Object {

    submethod TWEAK() { $jci_UserConfigurationInterfaceFactory or org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory.jclinit; }

    method jclinit() {
        return if $jci_UserConfigurationInterfaceFactory;
        $jci_UserConfigurationInterfaceFactory = True;
    }
    method jsget_configurationName() is rw { $jci_UserConfigurationInterfaceFactory or org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory.jclinit; $jsf_UserConfigurationInterfaceFactory__configurationName }

    method initFields_UserConfigurationInterfaceFactory() {
        self;
    }
    method jinit_UserConfigurationInterfaceFactory_0() {
        self.jinit_Object_0();
        self.initFields_UserConfigurationInterfaceFactory();
        self;
    }
    multi method getInstance_1($document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        $jci_UserConfigurationInterfaceFactory or org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory.jclinit;
        my $configurationNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationData').jsget_NAME, $document.getChildNodes_0());
        return JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationView').new.jinit_UserConfigurationView_1($configurationNode).getUserConfigurationInterface_0();
    }
    multi method getInstance_1($userRole is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::role::UserRole')) }) {
        $jci_UserConfigurationInterfaceFactory or org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory.jclinit;
        my $abPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0()) ~ JR.s(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_USERCONFIGURATIONPATH)), (JR.s((JR.s((JR.s($jsf_UserConfigurationInterfaceFactory__configurationName) ~ JR.s($userRole.toString_0()))) ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_EXTENSION_SEP))) ~ JR.s(JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationData').jsget_UNCRYPTED_EXTENSION)));
        my $documentString = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationData').jsget_UNCRYPTED_EXTENSION, JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationData').jsget_ENCRYPTED_EXTENSION).get_1($abPath);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($documentString);
        return JR.c('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory').getInstance_1($document);
    }
    method getInstance_0() {
        $jci_UserConfigurationInterfaceFactory or org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory.jclinit;
        return JR.c('org::allbinary::business::user::modules::configuration::UserConfiguration').new.jinit_UserConfiguration_0();
    }
}


JR.register('org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory', org::allbinary::business::user::modules::configuration::UserConfigurationInterfaceFactory);

