# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::visual::transform::info::TransformInfoInterface;
my $jci_TransformInfo;

class org::allbinary::logic::visual::transform::info::TransformInfo is java::lang::Object does org::allbinary::logic::visual::transform::info::TransformInfoInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_abeClientInformation is rw = Any;
    has $.jf_isChild is rw = False;
    has $.jf_name is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_objectFileName is rw = Any;
    has $.jf_anyType is rw = Any;
    has $.jf_objectConfigFileName is rw = Any;
    has $.jf_objectConfigInterface is rw = Any;
    has $.jf_template is rw = Any;
    has $.jf_templateFileName is rw = Any;
    has $.jf_dataFileName is rw = Any;
    has $.jf_data is rw = Any;

    submethod TWEAK() { $jci_TransformInfo or org::allbinary::logic::visual::transform::info::TransformInfo.jclinit; }

    method jclinit() {
        return if $jci_TransformInfo;
        $jci_TransformInfo = True;
    }

    method initFields_TransformInfo() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        $!jf_isChild = False;
        $!jf_data = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        self;
    }
    method jinit_TransformInfo_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfo();
        self;
    }
    method jinit_TransformInfo_1($name is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfo();
        self.setName_1($name);
        self;
    }
    method jinit_TransformInfo_5($name is copy, $objectFileName is copy, $objectConfigFileName is copy, $templateFileName is copy, $dataFileName is copy) {
        self.jinit_Object_0();
        self.initFields_TransformInfo();
        self.setName_1($name);
        self.setObjectFile_1($objectFileName);
        self.setObjectConfigFile_1($objectConfigFileName);
        self.setTemplateFile_1($templateFileName);
        self.setDataFile_1($dataFileName);
        self;
    }
    method override_1($hashMap is copy) {
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        my $aName = $hashMap.get_1($transformInfoData.jf_NAME);
        if ((!$stringValidationUtil.isEmpty_1($aName))) {
            $!jf_name = $aName;
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('TransformInfo properties overridden for: ');
            $stringBuffer.append_1(self.getName_0());
            $stringBuffer.append_1("\n properties: ");
            $stringBuffer.append_1($hashMap.toString_0());
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'override(HashMap hashMap)');
        }
        my $aStoreName = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
        if ((!$stringValidationUtil.isEmpty_1($aStoreName))) {
            $!jf_storeName = $aStoreName;
        }
        my $aObjectFileName = $hashMap.get_1($transformInfoData.jf_OBJECTFILENAME);
        if ((!$stringValidationUtil.isEmpty_1($aObjectFileName))) {
            $!jf_objectFileName = $aObjectFileName;
        }
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
        $stringBuffer.append_1($!jf_storeName);
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        my $fileAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $aObject = $hashMap.get_1($transformInfoData.jf_OBJECT);
        if ((!$stringValidationUtil.isEmpty_1($aObject))) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('TransformInfo override view Object for: ') ~ JR.s(self.getName_0())), self, 'override(HashMap hashMap)');
            }
            my $fileDataString = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::viewObject::TransformInfoObjectData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($fileAbPath.toString_0(), $aObject));
            if ((($fileDataString).defined)) {
                $!jf_anyType = $fileDataString;
            }
        }
        if ((!$stringValidationUtil.isEmpty_1($hashMap.get_1($transformInfoData.jf_OBJECTCONFIG)))) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('TransformInfo override ObjectConfig for: ') ~ JR.s(self.getName_0())), self, 'override(HashMap hashMap)');
            }
            self.setObjectConfig_1($hashMap.get_1($transformInfoData.jf_OBJECTCONFIG));
        }
        my $objectConfigFileName = $hashMap.get_1($transformInfoData.jf_OBJECTCONFIGFILENAME);
        if ((!$stringValidationUtil.isEmpty_1($objectConfigFileName))) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('TransformInfo override ObjectConfig File for: ') ~ JR.s(self.getName_0())), self, 'override(HashMap hashMap)');
            }
            self.setObjectConfigFile_1($objectConfigFileName);
        }
        my $type = $hashMap.get_1(JR.c('org::allbinary::logic::io::OutputTypeData').getInstance_0().jf_NAME);
        if ((!$stringValidationUtil.isEmpty_1($type))) {
            if ((!(self.getObjectConfigInterface_0()).defined)) {
                self.setObjectConfigInterface_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfig').new.jinit_TransformInfoObjectConfig_1(self));
            }
            self.getObjectConfigInterface_0().setOutputTypeName_1($type);
        }
        my $aTemplateFileName = $hashMap.get_1($transformInfoData.jf_TEMPLATEFILENAME);
        if ((!$stringValidationUtil.isEmpty_1($aTemplateFileName))) {
            $!jf_templateFileName = $aTemplateFileName;
        }
        my $aTemplate = $hashMap.get_1($transformInfoData.jf_TEMPLATE);
        if ((!$stringValidationUtil.isEmpty_1($aTemplate))) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('TransformInfo override Template for: ') ~ JR.s(self.getName_0())), self, 'override(HashMap hashMap)');
            }
            my $fileDataString = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::template::TransformInfoTemplateData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($fileAbPath.toString_0(), $aTemplate));
            if ((!$stringValidationUtil.isEmpty_1($fileDataString))) {
                $!jf_template = $fileDataString;
            }
        }
        my $aDataFileName = $hashMap.get_1($transformInfoData.jf_DATAFILENAME);
        if ((!$stringValidationUtil.isEmpty_1($aDataFileName))) {
            $!jf_dataFileName = $aDataFileName;
        }
        my $aData = $hashMap.get_1($transformInfoData.jf_DATA);
        if ((!$stringValidationUtil.isEmpty_1($aData))) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                $!jf_logUtil.putF_3((JR.s('TransformInfo override Data for: ') ~ JR.s(self.getName_0())), self, 'override(HashMap hashMap)');
            }
            my $fileDataString = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($fileAbPath.toString_0(), $aData));
            if ((!$stringValidationUtil.isEmpty_1($fileDataString))) {
                $!jf_data = $fileDataString;
            }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
            $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Name: ');
            $stringBuffer.append_1($aName);
            $stringBuffer.append_1("\nTemp Object File: ");
            $stringBuffer.append_1($aObject);
            $stringBuffer.append_1("\nTemp Object Config File: ");
            $stringBuffer.append_1(self.getObjectConfigFilePath_0().toString_0());
            $stringBuffer.append_1("\nTemp Template File: ");
            $stringBuffer.append_1($aTemplate);
            $stringBuffer.append_1("\nTemp Data File: ");
            $stringBuffer.append_1($aData);
            $stringBuffer.append_1("\nStore Name: ");
            $stringBuffer.append_1($aStoreName);
            $stringBuffer.append_1("\nObjectFile: ");
            $stringBuffer.append_1(self.getObjectFile_0());
            $stringBuffer.append_1('->TransformInfo');
            $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'TransformInfoInterface(HashMap)');
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORY)) {
            $!jf_logUtil.putF_3(self.log_0(), self, 'override');
        }
    }
    method log_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Name: ');
        $stringBuffer.append_1($!jf_name);
        $stringBuffer.append_1("\nObject File: ");
        $stringBuffer.append_1($!jf_objectFileName);
        $stringBuffer.append_1("\nObject Config File Path: ");
        $stringBuffer.append_1(self.getObjectConfigFile_0());
        $stringBuffer.append_1("\nTemplate File: ");
        $stringBuffer.append_1($!jf_templateFileName);
        $stringBuffer.append_1("\nData File: ");
        $stringBuffer.append_1($!jf_dataFileName);
        $stringBuffer.append_1("\nStore Name: ");
        $stringBuffer.append_1($!jf_storeName);
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE);
        $stringBuffer.append_1(self.getObjectFile_0());
        $stringBuffer.append_1('->TransformInfo');
        $stringBuffer.append_1('TransformInfoInterface(HashMap)');
        return $stringBuffer.toString_0();
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method getStoreName_0() {
        return $!jf_storeName;
    }
    method setObject_1($anyType is copy) {
        $!jf_anyType = $anyType;
    }
    method setObjectFile_1($value is copy) {
        $!jf_objectFileName = $value;
    }
    method setTemplate_1($value is copy) {
        $!jf_template = $value;
    }
    method setTemplateFile_1($value is copy) {
        $!jf_templateFileName = $value;
    }
    method setObjectConfigFileName_1($value is copy) {
        $!jf_objectConfigFileName = $value;
    }
    method setObjectConfigFile_1($value is copy) {
        $!jf_objectConfigFileName = $value;
        self.setObjectConfigInterface_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory').getInstance_0().getInstance_3($!jf_abeClientInformation, self, self.getObjectConfigFilePath_0()));
    }
    method setObjectConfig_1($value is copy) {
        my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($value);
        self.setObjectConfigInterface_1(JR.c('org::allbinary::logic::visual::transform::info::objectConfig::TransformInfoObjectConfigAndManipulatorFactory').getInstance_0().getInstance_3($!jf_abeClientInformation, self, $document));
    }
    method setDataFile_1($value is copy) {
        $!jf_dataFileName = $value;
    }
    method setData_1($value is copy) {
        $!jf_data = $value;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getObject_0() {
        return $!jf_anyType;
    }
    method getObjectFile_0() {
        return $!jf_objectFileName;
    }
    method getTemplate_0() {
        return $!jf_template;
    }
    method getTemplateFile_0() {
        return $!jf_templateFileName;
    }
    method getTemplateFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbFilePath').new.jinit_AbFilePath_1(self.getTemplateFile_0());
    }
    method getObjectConfigFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbFilePath').new.jinit_AbFilePath_1(self.getObjectConfigFile_0());
    }
    method getDataFilePath_0() {
        return JR.c('org::allbinary::logic::io::path::AbFilePath').new.jinit_AbFilePath_1(self.getDataFile_0());
    }
    method getObjectConfigFile_0() {
        return $!jf_objectConfigFileName;
    }
    method getData_0() {
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        my $dataFileString = self.getDataFile_0();
        if ((!$stringValidationUtil.isEmpty_1($dataFileString))) {
            {
                my $fileData = JR.c('org::allbinary::logic::control::crypt::file::CryptFileReader').new.jinit_CryptFileReader_2(JR.c('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData').getInstance_0().jf_UNCRYPTED_EXTENSION, JR.c('org::allbinary::logic::visual::transform::info::data::TransformInfoDataData').getInstance_0().jf_ENCRYPTED_EXTENSION).get_1(self.getDataFilePath_0());
                if ((!$stringValidationUtil.isEmpty_1($!jf_data))) {
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEW)) {
                        $!jf_logUtil.putF_3((JR.s('Data File overriding existing data: ') ~ JR.str(self.getDataFilePath_0())), self, 'getData()');
                    }
                }
                $!jf_data = $fileData;
                CATCH { default {
                    my $jcaughtN81568 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN81568, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN81568;
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                    $!jf_logUtil.put_4((JR.s('Could Not Load Data from: ') ~ JR.str(self.getDataFile_0())), self, 'getData()', $e);
                }
                    } else {
                        JR.throw($jcaughtN81568);
                    }
                } }
            }
        }
        {
            if ((!$stringValidationUtil.isEmpty_1($!jf_data))) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                    $!jf_logUtil.putF_3((JR.s('Data: ') ~ JR.s(JR.c('org::allbinary::data::tree::dom::document::XmlDocumentHelper').toString_1(JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($!jf_data)))), self, 'getData()');
                }
            } else {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('Name: ');
                    $stringBuffer.append_1($!jf_name);
                    $stringBuffer.append_1("\nEmpty Data For: ");
                    $stringBuffer.append_1($dataFileString);
                    $stringBuffer.append_1("\nPath: ");
                    $stringBuffer.append_1(self.getDataFilePath_0().toFileSystemString_0());
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'getData()');
                    }
                }
            }
            CATCH { default {
                my $jcaughtN82037 = JR.caught($_);
                if (JR.instanceOf($jcaughtN82037, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN82037;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4((JR.s('Could Not Preview Data: ') ~ JR.s($!jf_data)), self, 'getData()', $e);
            }
                } else {
                    JR.throw($jcaughtN82037);
                }
            } }
        }
        return $!jf_data;
    }
    method getDataDocument_0() {
        my $localData = self.getData_0();
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ($stringValidationUtil.isEmpty_1($localData)) {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.putF_3('No Data So Creating New Document', self, 'getDataDocument()');
            }
            return JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_0();
        } else {
            my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($localData);
            return $document;
        }
    }
    method getDataFile_0() {
        return $!jf_dataFileName;
    }
    method toHashMap_0() {
        my $transformInfoData = JR.c('org::allbinary::logic::visual::transform::info::TransformInfoData').getInstance_0();
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2($transformInfoData.jf_NAME, $!jf_name);
        $hashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
        $hashMap.put_2($transformInfoData.jf_OBJECTFILENAME, $!jf_objectFileName);
        $hashMap.put_2($transformInfoData.jf_OBJECT, $!jf_anyType);
        $hashMap.put_2($transformInfoData.jf_OBJECTCONFIGFILENAME, self.getObjectConfigFile_0());
        $hashMap.put_2($transformInfoData.jf_OBJECTCONFIG, JR.c('org::allbinary::logic::control::crypt::Encoder').encode_1(self.getObjectConfigInterface_0().toString_0().getBytes_0()));
        $hashMap.put_2($transformInfoData.jf_TEMPLATEFILENAME, $!jf_templateFileName);
        $hashMap.put_2($transformInfoData.jf_TEMPLATE, $!jf_template);
        $hashMap.put_2($transformInfoData.jf_DATAFILENAME, $!jf_dataFileName);
        $hashMap.put_2($transformInfoData.jf_DATA, JR.c('org::allbinary::logic::control::crypt::Encoder').encode_1($!jf_data.getBytes_0()));
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $hashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        return $hashMap;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($!jf_name);
        $vector.add_1($!jf_storeName);
        $vector.add_1($!jf_objectFileName);
        $vector.add_1($!jf_anyType);
        $vector.add_1(self.getObjectConfigFile_0());
        $vector.add_1(JR.c('org::allbinary::logic::control::crypt::Encoder').encode_1(self.getObjectConfigInterface_0().toString_0().getBytes_0()));
        $vector.add_1($!jf_templateFileName);
        $vector.add_1($!jf_template);
        $vector.add_1($!jf_dataFileName);
        $vector.add_1(JR.c('org::allbinary::logic::control::crypt::Encoder').encode_1($!jf_data.getBytes_0()));
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $vector.add_1($time);
        $vector.add_1($time);
        return $vector;
    }
    method getKey_0() {
        return self.getName_0();
    }
    method setChild_0() {
        $!jf_isChild = True;
    }
    method isChild_0() {
        return $!jf_isChild;
    }
    method getObjectConfigInterface_0() {
        return $!jf_objectConfigInterface;
    }
    method setObjectConfigInterface_1($objectConfigInterface is copy) {
        $!jf_objectConfigInterface = $objectConfigInterface;
    }
}


JR.register('org::allbinary::logic::visual::transform::info::TransformInfo', org::allbinary::logic::visual::transform::info::TransformInfo);

