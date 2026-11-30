# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
use v6.d;
need JR;
need java::lang::Object;
my $jci_GenericProfile;

class org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_vector is rw = Any;
    has $.jf_genericProfileActions is rw = Any;

    submethod TWEAK() { $jci_GenericProfile or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile.jclinit; }

    method jclinit() {
        return if $jci_GenericProfile;
        $jci_GenericProfile = True;
    }

    method initFields_GenericProfile() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    multi method jinit_GenericProfile_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_GenericProfile();
        self.setName_1(JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($node));
        $!jf_vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $nodeList = $node.getChildNodes_0();
        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('Name: ') ~ JR.s(self.getName_0()))) ~ JR.s(' Child Nodes: '))) ~ JR.str($nodeList.getLength_0())), self, 'Contructor');
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $profileNode = $nodeList.item_1($index);
            if (($profileNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerData').jsget_NAME) == 0)) {
                my $genericProfileDataWorkerType = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileDataWorkerType').getInstance_1($profileNode);
                $!jf_logUtil.putF_3((JR.s('Adding GenericProfileDataWorkerType: ') ~ JR.s($genericProfileDataWorkerType.toString_0())), self, 'Contructor');
                $!jf_vector.add_1($genericProfileDataWorkerType);
            }
        }
        }
        self;
    }
    multi method jinit_GenericProfile_1($name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_GenericProfile();
        self.setName_1($name);
        $!jf_vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method getGenericProfileDataWorkerTypeVector_0() {
        return $!jf_vector;
    }
    method add_1($genericProfileDataWorkerType is copy) {
        if ((!$!jf_vector.contains_1($genericProfileDataWorkerType))) {
            $!jf_vector.add_1($genericProfileDataWorkerType);
        }
    }
    method remove_1($genericProfileDataWorkerType is copy) {
        $!jf_vector.remove_1($genericProfileDataWorkerType);
    }
    method toXmlNode_1($document is copy) {
        my $node = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createTextNode_3($document, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData').jsget_NAME, $!jf_name);
        my $size = $!jf_vector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $genericProfileDataWorkerType = $!jf_vector.get_1($index);
            $node.appendChild_1($genericProfileDataWorkerType.toXmlNode_1($document));
        }
        }
        return $node;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method getGenericProfileActions_0() {
        return $!jf_genericProfileActions;
    }
    method setGenericProfileActions_1($genericProfileActions is copy) {
        $!jf_genericProfileActions = $genericProfileActions;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile', org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile);

