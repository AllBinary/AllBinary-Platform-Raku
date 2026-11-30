# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile.actions
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
need org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface;
my $jci_GenericProfileActions;
my $jsf_GenericProfileActions__DEFAULT_PROFILE_ACTIONS_PATH = Any;

class org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface does org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonFileStrings is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_genericProfileActionsJPanel is rw = Any;
    has $.jf_actionsDefaultListModelHelper is rw = Any;
    has $.jf_hashMap is rw = Any;

    submethod TWEAK() { $jci_GenericProfileActions or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions.jclinit; }

    method jclinit() {
        return if $jci_GenericProfileActions;
        $jci_GenericProfileActions = True;
        $jsf_GenericProfileActions__DEFAULT_PROFILE_ACTIONS_PATH = (JR.s(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles').jsget_DEFAULT_PROFILES_PATH) ~ JR.s('actions/'));
    }
    method jsget_DEFAULT_PROFILE_ACTIONS_PATH() is rw { $jci_GenericProfileActions or org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions.jclinit; $jsf_GenericProfileActions__DEFAULT_PROFILE_ACTIONS_PATH }

    method initFields_GenericProfileActions() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonFileStrings = JR.c('org::allbinary::logic::io::file::CommonDataFileStrings').getInstance_0();
        self;
    }
    method jinit_GenericProfileActions_2($genericProfileActionsJPanel is copy, $name is copy) {
        self.jinit_Object_0();
        self.initFields_GenericProfileActions();
        self.setName_1($name);
        self.init_1($genericProfileActionsJPanel);
        self.load_0();
        self;
    }
    multi method jinit_GenericProfileActions_3($genericProfileActionsJPanel is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel')) }, $abPath is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::logic::io::path::AbPath')) }, $name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_GenericProfileActions();
        self.setName_1($name);
        self.init_1($genericProfileActionsJPanel);
        self.load_0();
        self;
    }
    multi method jinit_GenericProfileActions_3($genericProfileActionsJPanel is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsJPanel')) }, $fileInputStream is copy where { !.defined || JR.instanceOf($_, JR.c('java::io::FileInputStream')) }, $name is copy where { !.defined || $_ ~~ Str }) {
        self.jinit_Object_0();
        self.initFields_GenericProfileActions();
        self.setName_1($name);
        self.init_1($genericProfileActionsJPanel);
        self.fileInit_1($fileInputStream);
        self;
    }
    method init_1($genericProfileActionsJPanel is copy) {
        self.setGenericProfileActionsJPanel_1($genericProfileActionsJPanel);
        $!jf_actionsDefaultListModelHelper = JR.c('org::allbinary::input::automation::module::DefaultListModelHelper').new.jinit_DefaultListModelHelper_0();
        self.setHashMap_1(JR.c('java::util::HashMap').new.jinit_HashMap_0());
    }
    method save_0() {
        my $idFile = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1((JR.s((JR.s($jsf_GenericProfileActions__DEFAULT_PROFILE_ACTIONS_PATH) ~ JR.s(self.getName_0()))) ~ JR.s($!jf_commonFileStrings.jf__XML)));
        my $idOutData = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($idFile);
        $idOutData.writeBytes_1(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.toXmlDoc_0()));
    }
    method getFile_1($name is copy) {
        my $fileName = (JR.s((JR.s($jsf_GenericProfileActions__DEFAULT_PROFILE_ACTIONS_PATH) ~ JR.s($name))) ~ JR.s($!jf_commonFileStrings.jf__XML));
        return JR.c('java::io::File').new.jinit_File_1($fileName);
    }
    method load_0() {
        my $file = self.getFile_1(self.getName_0());
        if ($file.isFile_0()) {
            my $idFile = JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1($file);
            self.fileInit_1($idFile);
        } else {
            $!jf_logUtil.putF_3((JR.s('No Profile: ') ~ JR.str($file.getAbsolutePath_0())), self, 'Contructor');
        }
    }
    method fileInit_1($fileInputStream is copy) {
        my $bytes = JR.newArray(100000, 0);
        my $length = $fileInputStream.read_1($bytes);
        my $data = JR.newString($bytes);
        my $endIndex = $data.lastIndexOf_1(62);
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data.substring_2(0, JR.i32($endIndex + 1)));
        my $nameNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsData').jsget_NAME);
        $!jf_logUtil.putF_3((JR.s('Number Of Profiles Specified: ') ~ JR.str($nameNodeList.getLength_0())), self, 'Contructor');
        {
            my $index = 0;
            loop (; ($index < $nameNodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $node = $nameNodeList.item_1($index);
            my $nodeList = $node.getChildNodes_0();
            if ((($nodeList).defined)) {
                self.initActions_1($nodeList);
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_NAME) ~ JR.s(' Name Node Node Children'))));
            }
        }
        }
        $!jf_logUtil.putF_3((JR.s((JR.s('Loaded: ') ~ JR.str(self.getHashMap_0().size_0()))) ~ JR.s(' Configuration Profile Action(s)')), self, 'Contructor');
        self.getDefaultListModelHelper_0().initDefaultModelList_0();
    }
    method initActions_1($nodeList is copy) {
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $actionNode = $nodeList.item_1($index);
            if ((($actionNode).defined)) {
                my $genericConfigurationProfileAction = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction').new.jinit_GenericProfileAction_2(self.getGenericProfileActionsJPanel_0().getGenericProfileActionJPanel_0(), $actionNode);
                self.getHashMap_0().put_2($genericConfigurationProfileAction.getName_0(), $genericConfigurationProfileAction);
                self.getDefaultListModelHelper_0().add_1($genericConfigurationProfileAction.getName_0());
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_NAME) ~ JR.s(' Node Null'))));
            }
        }
        }
    }
    method getDefaultListModelHelper_0() {
        return $!jf_actionsDefaultListModelHelper;
    }
    method getAction_1($string is copy) {
        return self.getHashMap_0().get_1($string);
    }
    method add_1($name is copy) {
        my $genericProfileAction = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileAction').new.jinit_GenericProfileAction_1($name);
        self.getHashMap_0().put_2($genericProfileAction.getName_0(), $genericProfileAction);
        self.getDefaultListModelHelper_0().add_1($genericProfileAction.getName_0());
        self.getDefaultListModelHelper_0().initDefaultModelList_0();
        self.save_0();
    }
    method remove_1($name is copy) {
        self.getHashMap_0().remove_1($name);
        self.getDefaultListModelHelper_0().remove_1($name);
        self.getDefaultListModelHelper_0().initDefaultModelList_0();
        self.save_0();
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_logUtil.putF_3((JR.s('HashMap: ') ~ JR.s($hashMap.toString_0())), self, 'toHashMap()');
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionsData').jsget_NAME);
        my $set = self.getHashMap_0().keySet_0();
        my $actionNameArray = $set.toArray_0();
        my $size = $actionNameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $nextActionName = $actionNameArray[$index];
            my $nextGenericProfileAction = self.getAction_1($nextActionName);
            $node.appendChild_1($nextGenericProfileAction.toXmlNode_1($document));
        }
        }
        return $node;
    }
    method toXmlDoc_0() {
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        my $node = self.toXmlNode_1($document);
        $document.appendChild_1($node);
        return $document;
    }
    method getGenericProfileActionsJPanel_0() {
        return $!jf_genericProfileActionsJPanel;
    }
    method setGenericProfileActionsJPanel_1($genericProfileActionsJPanel is copy) {
        $!jf_genericProfileActionsJPanel = $genericProfileActionsJPanel;
    }
    method getHashMap_0() {
        return $!jf_hashMap;
    }
    method setHashMap_1($hashMap is copy) {
        $!jf_hashMap = $hashMap;
    }
    method getName_0() {
        return $!jf_name;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions', org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActions);

