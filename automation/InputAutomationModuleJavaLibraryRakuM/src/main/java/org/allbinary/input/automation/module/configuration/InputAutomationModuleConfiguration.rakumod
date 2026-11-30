# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.configuration
use v6.d;
need JR;
need java::lang::Object;
my $jci_InputAutomationModuleConfiguration;

class org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_className is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_inputAutomationModuleInterface is rw = Any;

    submethod TWEAK() { $jci_InputAutomationModuleConfiguration or org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration.jclinit; }

    method jclinit() {
        return if $jci_InputAutomationModuleConfiguration;
        $jci_InputAutomationModuleConfiguration = True;
    }

    method initFields_InputAutomationModuleConfiguration() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_InputAutomationModuleConfiguration_0() {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfiguration();
        self;
    }
    method jinit_InputAutomationModuleConfiguration_2($abeClientInformation is copy, $node is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfiguration();
        self.init_2($abeClientInformation, $node);
        self;
    }
    method jinit_InputAutomationModuleConfiguration_3($abeClientInformation is copy, $name is copy, $className is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfiguration();
        self.setName_1($name);
        self.setClassName_1($className);
        self.init_1($abeClientInformation);
        self;
    }
    method jinit_InputAutomationModuleConfiguration_1($inputAutomationModuleInterface is copy) {
        self.jinit_Object_0();
        self.initFields_InputAutomationModuleConfiguration();
        self.setInputAutomationModuleInterface_1($inputAutomationModuleInterface);
        self.setClassName_1(JR.getClass($!jf_inputAutomationModuleInterface).getName_0());
        self;
    }
    method init_2($abeClientInformation is copy, $node is copy) {
        my $nodeList = $node.getChildNodes_0();
        if ((($nodeList).defined)) {
            my $classNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME, $nodeList);
            if ((($classNameNode).defined)) {
                self.setClassName_1(JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($classNameNode));
                self.init_1($abeClientInformation);
            } else {
                $!jf_logUtil.putF_3('Class Node Null', self, $!jf_commonStrings.jf_INIT);
            }
        } else {
            $!jf_logUtil.putF_3((JR.s(JR.c('org::allbinary::input::automation::InputAutomationData').jsget_NAME) ~ JR.s(' Node Has No Children')), self, 'Contructor');
        }
    }
    method init_1($abeClientInformation is copy) {
        {
            $!jf_logUtil.putF_3((JR.s('Name: ') ~ JR.s(self.getName_0())), self, $!jf_commonStrings.jf_INIT);
            $!jf_logUtil.putF_3((JR.s('ClassName: ') ~ JR.s($!jf_className)), self, $!jf_commonStrings.jf_INIT);
            self.setInputAutomationModuleInterface_1(JR.c('org::allbinary::logic::system::loader::AbeFactory').getInstance_0().getInstance_0().getInstance_2($abeClientInformation, self.getClassName_0()));
            CATCH { default {
                my $jcaughtN70729 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70729, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70729;
            $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, $!jf_commonStrings.jf_INIT, $e);
            JR.throw(JR.c('java::lang::RuntimeException').new.jinit_RuntimeException_0());
                } else {
                    JR.throw($jcaughtN70729);
                }
            } }
        }
    }
    method toDomNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::module::InputAutomationModuleData').jsget_NAME);
        my $classNameNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::business::DynamicObjectData').jsget_NAME, self.getClassName_0());
        $node.appendChild_1($classNameNode);
        return $node;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_logUtil.putF_3((JR.s('Name: ') ~ JR.s($name)), self, 'setName');
        $!jf_name = $name;
    }
    method getClassName_0() {
        return $!jf_className;
    }
    method setClassName_1($className is copy) {
        $!jf_logUtil.putF_3((JR.s('ClassName : ') ~ JR.s($className)), self, 'setClassName');
        $!jf_className = $className;
    }
    method getInputAutomationModuleInterface_0() {
        return $!jf_inputAutomationModuleInterface;
    }
    method setInputAutomationModuleInterface_1($inputAutomationModuleInterface is copy) {
        $!jf_logUtil.putF_3((JR.s('InputAutomationModuleFactoryInterface : ') ~ JR.str($inputAutomationModuleInterface)), self, 'setInputAutomationModuleInterface');
        $!jf_inputAutomationModuleInterface = $inputAutomationModuleInterface;
        self.setName_1($!jf_inputAutomationModuleInterface.getName_0());
    }
}


JR.register('org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration', org::allbinary::input::automation::module::configuration::InputAutomationModuleConfiguration);

