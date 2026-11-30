# Generated Code Do Not Modify
# package org.allbinary.input.automation.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationConfigurationFactory;
my $jsf_InputAutomationConfigurationFactory__instance = Any;

class org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_inputAutomationConfiguration is rw = Any;

    submethod TWEAK() { $jci_InputAutomationConfigurationFactory or org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationConfigurationFactory;
        $jci_InputAutomationConfigurationFactory = True;
        $jsf_InputAutomationConfigurationFactory__instance = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory').new.jinit_InputAutomationConfigurationFactory_0();
    }
    method jsget_instance() is rw { $jci_InputAutomationConfigurationFactory or org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory.jclinit; $jsf_InputAutomationConfigurationFactory__instance }

    method initFields_InputAutomationConfigurationFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_inputAutomationConfiguration = Any;
        self;
    }
    method getInstance_0() {
        $jci_InputAutomationConfigurationFactory or org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory.jclinit;
        return $jsf_InputAutomationConfigurationFactory__instance;
    }
    method jinit_InputAutomationConfigurationFactory_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationConfigurationFactory();
        self;
    }
    method init_1($abeClientInformation is copy) {
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $INPUT_AUTOMATION_CONFIGURATION = 'InputAutomationConfiguration';
        my $file = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfiguration').getFile_0();
        if ($file.isFile_0()) {
            $logUtil.putF_3('LoadingConfiguration', $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.jf_INIT);
            my $jaxbContext = JR.c('javax::xml::bind::JAXBContext').newInstance_1(JR.classOf('org::allbinary::input::automation::configuration::InputAutomationConfiguration'));
            my $unmarshaller = $jaxbContext.createUnmarshaller_0();
            my $root = $unmarshaller.unmarshal_2(JR.c('javax::xml::transform::stream::StreamSource').new.jinit_StreamSource_1(JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1($file)), JR.classOf('org::allbinary::input::automation::configuration::InputAutomationConfiguration'));
            $!jf_inputAutomationConfiguration = $root.getValue_0();
            my $inputAutomationModuleConfigurationList = $!jf_inputAutomationConfiguration.getInputAutomationModuleConfigurationList_0();
            $logUtil.putF_3((JR.s((JR.s((JR.s('isInstalled: ') ~ JR.str($!jf_inputAutomationConfiguration.isInstalled_0()))) ~ JR.s(' inputAutomationModuleConfigurationList: '))) ~ JR.str($inputAutomationModuleConfigurationList)), $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.jf_INIT);
            if ((($inputAutomationModuleConfigurationList).defined)) {
                my $size = $inputAutomationModuleConfigurationList.size_0();
                my $inputAutomationModuleConfiguration = Any;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    $inputAutomationModuleConfiguration = $inputAutomationModuleConfigurationList.get_1($index);
                    $inputAutomationModuleConfiguration.init_1($abeClientInformation);
                }
                }
            }
            $logUtil.putF_3('LoadedConfiguration', $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.jf_INIT);
        } else {
            $logUtil.putF_3('New Configuration', $INPUT_AUTOMATION_CONFIGURATION, $commonStrings.jf_INIT);
            $!jf_inputAutomationConfiguration = JR.c('org::allbinary::input::automation::configuration::InputAutomationConfiguration').new.jinit_InputAutomationConfiguration_0();
        }
    }
}


JR.register('org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory', org::allbinary::input::automation::configuration::InputAutomationConfigurationFactory);

