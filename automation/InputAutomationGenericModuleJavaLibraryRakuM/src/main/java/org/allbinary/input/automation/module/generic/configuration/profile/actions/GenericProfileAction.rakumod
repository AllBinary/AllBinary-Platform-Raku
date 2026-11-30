# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_GenericProfileAction;

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_genericProfileActionScript is rw = Any;
    has $.jf_genericProfileActionJPanel is rw = Any;

    submethod TWEAK() { $jci_GenericProfileAction or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileAction;
        $jci_GenericProfileAction = True;
    }

    method initFields_GenericProfileAction() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericProfileAction_2($genericProfileActionJPanel is copy, $node is copy) {
        self.jinit_Object_0();
        self.initFields_GenericProfileAction();
        my $actionNameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_NAME, $node.getChildNodes_0());
        if ((($actionNameNode).defined)) {
            $!jf_name = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($actionNameNode);
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Profile Action Name Node Null'));
        }
        self.setGenericProfileActionScript_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript').new.jinit_GenericProfileActionScript_2($!jf_genericProfileActionJPanel, $node));
        self;
    }
    method jinit_GenericProfileAction_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_GenericProfileAction();
        $!jf_name = $name;
        self.setGenericProfileActionScript_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::script::GenericProfileActionScript').new.jinit_GenericProfileActionScript_1($!jf_genericProfileActionJPanel));
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_NAME, $!jf_name);
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNodeWithValueNodes_3($document, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_NAME, self.toHashMap_0());
        $node.appendChild_1(self.getGenericProfileActionScript_0().toXmlNode_1($document));
        return $node;
    }
    method getGenericProfileActionScript_0() {
        return $!jf_genericProfileActionScript;
    }
    method setGenericProfileActionScript_1($genericProfileActionScript is copy) {
        $!jf_genericProfileActionScript = $genericProfileActionScript;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction);

