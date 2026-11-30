# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config
use v6.d;
need JR;
need java::lang::Object;
my $jci_LogConfig;

class org::allbinary::logic::communication::log::config::LogConfig is java::lang::Object {
    has $.jf_isEnabled is rw = False;
    has $.jf_name is rw = Any;
    has $.jf_description is rw = Any;
    has $.jf_path is rw = Any;
    has $.jf_fileName is rw = Any;

    submethod TWEAK() { $jci_LogConfig or org::allbinary::logic::communication::log::config::LogConfig.jclinit; }

    method jclinit() {
        return if $jci_LogConfig;
        $jci_LogConfig = True;
    }

    method initFields_LogConfig() {
        self;
    }
    method jinit_LogConfig_4($aName is copy, $aDescription is copy, $aPath is copy, $aFileName is copy) {
        self.jinit_Object_0();
        self.initFields_LogConfig();
        $!jf_isEnabled = False;
        $!jf_name = $aName;
        $!jf_description = $aDescription;
        $!jf_path = $aPath;
        $!jf_fileName = $aFileName;
        self;
    }
    method jinit_LogConfig_1($node is copy) {
        self.jinit_Object_0();
        self.initFields_LogConfig();
        my $enabledValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_ENABLE, $node.getChildNodes_0());
        my $isEnabledString = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($enabledValueNode);
        $!jf_isEnabled = JR.c('org::allbinary::logic::java::bool::BooleanUtil').getInstance_0().getFromString_1($isEnabledString);
        my $logConfigData = JR.c('org::allbinary::logic::communication::log::config::LogConfigData').getInstance_0();
        my $nameValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($logConfigData.jf_NAME, $node.getChildNodes_0());
        $!jf_name = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($nameValueNode);
        my $descriptionValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($logConfigData.jf_DESCRIPTION, $node.getChildNodes_0());
        $!jf_description = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($descriptionValueNode);
        my $fileValueNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2($logConfigData.jf_FILE, $node.getChildNodes_0());
        $!jf_fileName = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($fileValueNode);
        self;
    }
    method getName_0() {
        return $!jf_name;
    }
    method isEnabled_0() {
        return $!jf_isEnabled;
    }
    method enable_0() {
        $!jf_isEnabled = True;
    }
    method disable_0() {
        $!jf_isEnabled = False;
    }
    method getDescription_0() {
        return $!jf_description;
    }
    method getFileName_0() {
        return $!jf_fileName;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method setDescription_1($value is copy) {
        $!jf_description = $value;
    }
    method setPath_1($value is copy) {
        $!jf_path = $value;
    }
    method setFileName_1($value is copy) {
        $!jf_fileName = $value;
    }
    method getDoc_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::PATH_GLOBALS').getInstance_0().jf_INIT_PATH);
        $stringBuffer.append_1(self.getFileName_0());
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($stringBuffer.toString_0());
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1(JR.c('org::allbinary::logic::io::AbFileLocalInputStream').new.jinit_AbFileLocalInputStream_1($file));
        return $document;
    }
    method getTypeVector_0() {
        my $logKeyVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $document = self.getDoc_0();
        my $logConfigTypesNodeList = $document.getElementsByTagName_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypesData').getInstance_0().jf_NAME);
        my $logConfigTypesNode = $logConfigTypesNodeList.item_1(0);
        my $logConfigTypeNodeVector = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getAllNodes_2(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeData').getInstance_0().jf_NAME, $logConfigTypesNode.getChildNodes_0());
        my $size = $logConfigTypeNodeVector.size_0();
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $node = $logConfigTypeNodeVector.get_1($i);
            my $logType = JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').getInstance_1($node);
            $logKeyVector.add_1($logType);
        }
        }
        return $logKeyVector;
    }
}


JR.register('org::allbinary::logic::communication::log::config::LogConfig', org::allbinary::logic::communication::log::config::LogConfig);

