# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationConfiguration;
my $jsf_InputAutomationConfiguration__FILENAME = 'InputAutomationConfig.xml';

class org::allbinary::input::automation::configuration::InputAutomationConfiguration is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_installed is rw = False;
    has $.jf_inputAutomationModuleConfigurationList is rw = Any;

    submethod TWEAK() { $jci_InputAutomationConfiguration or org::allbinary::input::automation::configuration::InputAutomationConfiguration.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationConfiguration;
        $jci_InputAutomationConfiguration = True;
    }
    method jsget_FILENAME() is rw { $jci_InputAutomationConfiguration or org::allbinary::input::automation::configuration::InputAutomationConfiguration.jclinit; $jsf_InputAutomationConfiguration__FILENAME }

    method initFields_InputAutomationConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InputAutomationConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationConfiguration();
        self;
    }
    method getFile_0() {
        $jci_InputAutomationConfiguration or org::allbinary::input::automation::configuration::InputAutomationConfiguration.jclinit;
        return JR.c('java::io::File').new.jinit_File_1($jsf_InputAutomationConfiguration__FILENAME);
    }
    method isInstalled_0() {
        return $!jf_installed;
    }
    method setInstalled_1($installed is copy) {
        $!jf_installed = $installed;
        $!jf_logUtil.putF_3((JR.s('Installed: ') ~ JR.str($installed)), self, 'setIntalled');
    }
    method getInputAutomationModuleConfigurationList_0() {
        return $!jf_inputAutomationModuleConfigurationList;
    }
    method save_0() {
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        my $file = JR.c('java::io::File').new.jinit_File_1($jsf_InputAutomationConfiguration__FILENAME);
        JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().copy_2(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($file.getAbsolutePath_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING), JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s($file.getAbsolutePath_0()) ~ JR.s('.bak.xml')), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING));
        my $jaxbContext = JR.c('javax::xml::bind::JAXBContext').newInstance_1(JR.classOf('org::allbinary::input::automation::configuration::InputAutomationConfiguration'));
        my $marshaller = $jaxbContext.createMarshaller_0();
        $marshaller.setProperty_2(JR.c('javax::xml::bind::Marshaller').jsget_JAXB_FORMATTED_OUTPUT, True);
        $marshaller.marshal_2(self, $document);
        JR.c('org::allbinary::data::tree::dom::document::DomDocumentFileHelper').save_2(JR.c('org::allbinary::logic::io::file::FileWrapperUtil').wrapFile_1($file), $document);
    }
}


JR.register('org::allbinary::input::automation::configuration::InputAutomationConfiguration', org::allbinary::input::automation::configuration::InputAutomationConfiguration);

