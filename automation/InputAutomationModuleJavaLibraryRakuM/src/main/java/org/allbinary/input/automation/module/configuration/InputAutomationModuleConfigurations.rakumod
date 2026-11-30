# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationModuleConfigurations;

class org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_hashMap is rw = Any;

    submethod TWEAK() { $jci_InputAutomationModuleConfigurations or org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleConfigurations;
        $jci_InputAutomationModuleConfigurations = True;
    }

    method initFields_InputAutomationModuleConfigurations() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_InputAutomationModuleConfigurations_2($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $file is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::File')) }) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfigurations();
        self.setHashMap_1(JR.c('java::util::HashMap').new.jinit_HashMap_0());
        my $bytes = JR.newArray(100000, 0);
        my $idFile = JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1($file);
        my $length = $idFile.read_1($bytes);
        my $data = JR.newString($bytes);
        my $endIndex = $data.lastIndexOf_1(62);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data.substring_2(0, JR.i32($endIndex + 1)));
        my $nodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::input::automation::module::NewInputAutomationModulesData').jsget_NAME);
        if (($nodeList.getLength_0() > 0)) {
            my $nameNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::input::automation::module::InputAutomationModuleData').jsget_NAME);
            $!jf_logUtil.putF_3((JR.s('Number Of Module(s) Specified: ') ~ JR.str($nameNodeList.getLength_0())), self, 'Contructor');
            {
                my $index = 0;
                loop (; ($index < $nameNodeList.getLength_0()); JR.inc('INT', $index, 1)) {
                my $node = $nameNodeList.item_1($index);
                self.add_1(JR.c('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration').new.jinit_InputAutomationModuleConfiguration_2($abeClientInformation, $node));
            }
            }
        }
        self;
    }
    multi method jinit_InputAutomationModuleConfigurations_2($abeClientInformation is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::system::security::licensing::AbeClientInformationInterface')) }, $document is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Document')) }) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfigurations();
        self.setHashMap_1(JR.c('java::util::HashMap').new.jinit_HashMap_0());
        my $nameNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::input::automation::module::InputAutomationModuleData').jsget_NAME);
        $!jf_logUtil.putF_3((JR.s('Number Of Module(s) Specified: ') ~ JR.str($nameNodeList.getLength_0())), self, 'Contructor');
        {
            my $index = 0;
            loop (; ($index < $nameNodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $node = $nameNodeList.item_1($index);
            self.add_1(JR.c('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration').new.jinit_InputAutomationModuleConfiguration_2($abeClientInformation, $node));
        }
        }
        self;
    }
    method jinit_InputAutomationModuleConfigurations_1($inputAutomationModuleConfigurationList is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfigurations();
        self.setHashMap_1(JR.c('java::util::HashMap').new.jinit_HashMap_0());
        my $size = $inputAutomationModuleConfigurationList.size_0();
        my $inputAutomationModuleConfiguration = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $inputAutomationModuleConfiguration = $inputAutomationModuleConfigurationList.get_1($index);
            self.add_1($inputAutomationModuleConfiguration);
        }
        }
        self;
    }
    method jinit_InputAutomationModuleConfigurations_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfigurations();
        self.setHashMap_1(JR.c('java::util::HashMap').new.jinit_HashMap_0());
        self;
    }
    method add_1($inputAutomationModuleConfiguration is copy) {
        self.getHashMap_0().put_2($inputAutomationModuleConfiguration.getClassName_0(), $inputAutomationModuleConfiguration);
    }
    method remove_1($inputAutomationModuleConfiguration is copy) {
        self.getHashMap_0().remove_1($inputAutomationModuleConfiguration.getClassName_0());
    }
    method getHashMap_0() {
        return $!jf_hashMap;
    }
    method setHashMap_1($hashMap is copy) {
        $!jf_hashMap = $hashMap;
    }
}


JR.register('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations', org::allbinary::input::automation::module::configuration::InputAutomationModuleConfigurations);

