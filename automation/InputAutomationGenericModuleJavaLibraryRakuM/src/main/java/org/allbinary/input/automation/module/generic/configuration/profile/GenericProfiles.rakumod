# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic.configuration.profile
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
need org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface;
my $jci_GenericProfiles;
my $jsf_GenericProfiles__DEFAULT_PROFILES_PATH = './modules/configs/profiles/';
my $jsf_GenericProfiles__DEFAULT_PROFILE_ACTIONS_PATH = Any;
my $jsf_GenericProfiles__DEFAULT_FILE = Any;

class org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface does org::allbinary::data::tree::dom::document::mapping::DomDocumentMappingInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_hashMap is rw = Any;
    has $.jf_profilesDefaultListModelHelper is rw = Any;
    has $.jf_fileName is rw = Any;

    submethod TWEAK() { $jci_GenericProfiles or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles.jclinit; }

    method jclinit() {
        return if $jci_GenericProfiles;
        $jci_GenericProfiles = True;
        $jsf_GenericProfiles__DEFAULT_PROFILE_ACTIONS_PATH = (JR.s($jsf_GenericProfiles__DEFAULT_PROFILES_PATH) ~ JR.s('actions/'));
        $jsf_GenericProfiles__DEFAULT_FILE = (JR.s($jsf_GenericProfiles__DEFAULT_PROFILES_PATH) ~ JR.s('profiles.xml'));
    }
    method jsget_DEFAULT_PROFILES_PATH() is rw { $jci_GenericProfiles or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles.jclinit; $jsf_GenericProfiles__DEFAULT_PROFILES_PATH }
    method jsget_DEFAULT_PROFILE_ACTIONS_PATH() is rw { $jci_GenericProfiles or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles.jclinit; $jsf_GenericProfiles__DEFAULT_PROFILE_ACTIONS_PATH }
    method jsget_DEFAULT_FILE() is rw { $jci_GenericProfiles or org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles.jclinit; $jsf_GenericProfiles__DEFAULT_FILE }

    method initFields_GenericProfiles() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_GenericProfiles_1($fileName is copy) {
        self.jinit_Object_0();
        self.initFields_GenericProfiles();
        $!jf_fileName = $fileName;
        $!jf_profilesDefaultListModelHelper = JR.c('org::allbinary::input::automation::module::DefaultListModelHelper').new.jinit_DefaultListModelHelper_0();
        $!jf_hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        if (JR.c('java::io::File').new.jinit_File_1($fileName).isFile_0()) {
            my $bytes = JR.newArray(100000, 0);
            my $idFile = JR.c('java::io::FileInputStream').new.jinit_FileInputStream_1($fileName);
            my $length = $idFile.read_1($bytes);
            my $data = JR.newString($bytes);
            my $endIndex = $data.lastIndexOf_1(62);
            my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($data.substring_2(0, JR.i32($endIndex + 1)));
            my $nodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData').jsget_NAME);
            $!jf_logUtil.putF_3((JR.s('Number Of Profiles Specified: ') ~ JR.str($nodeList.getLength_0())), self, 'Contructor');
            if ((($nodeList).defined)) {
                self.initProfiles_1($nodeList.item_1(0));
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::actions::GenericProfileActionData').jsget_NAME) ~ JR.s(' Name Node Node Children'))));
            }
            $!jf_logUtil.putF_3((JR.s((JR.s('Loaded: ') ~ JR.str($!jf_hashMap.size_0()))) ~ JR.s(' Configuration Profile Actions')), self, 'Contructor');
        } else {
            $!jf_logUtil.putF_3((JR.s('No Generic Profile: ') ~ JR.s($fileName)), self, 'Contructor');
        }
        self.getDefaultListModelHelper_0().initDefaultModelList_0();
        self;
    }
    method initProfiles_1($node is copy) {
        my $nodeList = $node.getChildNodes_0();
        {
            my $index = 0;
            loop (; ($index < $nodeList.getLength_0()); JR.inc('INT', $index, 1)) {
            my $profileNameNode = $nodeList.item_1($index);
            if (($profileNameNode.getNodeName_0().compareTo_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfileData').jsget_NAME) == 0)) {
                my $genericProfile = JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile').new.jinit_GenericProfile_1($profileNameNode);
                $!jf_hashMap.put_2($genericProfile.getName_0(), $genericProfile);
                self.getDefaultListModelHelper_0().add_1($genericProfile.getName_0());
            }
        }
        }
    }
    method getDefaultListModelHelper_0() {
        return $!jf_profilesDefaultListModelHelper;
    }
    method get_1($name is copy) {
        my $genericProfile = $!jf_hashMap.get_1($name);
        if ((!($genericProfile).defined)) {
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.putF_3((JR.s((JR.s((JR.s('No Generic Profile Named: ') ~ JR.s($name))) ~ JR.s(' availability was: '))) ~ JR.str($!jf_hashMap)), self, $commonStrings.jf_GET);
        }
        return $genericProfile;
    }
    method add_1($name is copy) {
        $!jf_hashMap.put_2($name, JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfile').new.jinit_GenericProfile_1($name));
        self.getDefaultListModelHelper_0().add_1($name);
        self.getDefaultListModelHelper_0().initDefaultModelList_0();
        self.save_0();
    }
    method remove_1($name is copy) {
        $!jf_hashMap.remove_1($name);
        self.getDefaultListModelHelper_0().remove_1($name);
        self.getDefaultListModelHelper_0().initDefaultModelList_0();
        self.save_0();
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfilesData').jsget_NAME);
        my $set = $!jf_hashMap.keySet_0();
        my $nameArray = $set.toArray_0();
        my $size = $nameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $genericProfile = $!jf_hashMap.get_1($nameArray[$index]);
            $node.appendChild_1($genericProfile.toXmlNode_1($document));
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
    method save_0() {
        my $idFile = JR.c('java::io::FileOutputStream').new.jinit_FileOutputStream_1($!jf_fileName);
        my $idOutData = JR.c('java::io::DataOutputStream').new.jinit_DataOutputStream_1($idFile);
        my $documentString = JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(self.toXmlDoc_0());
        $idOutData.writeBytes_1($documentString);
    }
}


JR.register('org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles', org::allbinary::input::automation::module::generic::configuration::profile::GenericProfiles);

