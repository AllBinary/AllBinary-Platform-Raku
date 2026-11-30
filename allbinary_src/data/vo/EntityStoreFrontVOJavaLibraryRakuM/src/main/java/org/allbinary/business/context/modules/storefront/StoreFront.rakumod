# Generated Code Do Not Modify
# package org.allbinary.business.context.modules.storefront
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::context::modules::storefront::StoreFrontInterface;
my $jci_StoreFront;
my $jsf_StoreFront__RESOURCES = Any;

class org::allbinary::business::context::modules::storefront::StoreFront is java::lang::Object does org::allbinary::business::context::modules::storefront::StoreFrontInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_directory is rw = Any;
    has $.jf_stringUtil is rw = Any;
    has $.jf_abPathUtil is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_basketName is rw = Any;
    has $.jf_homeHostName is rw = Any;
    has $.jf_homeHostNamePath is rw = Any;
    has $.jf_hostName is rw = Any;
    has $.jf_hostNamePath is rw = Any;
    has $.jf_testHomeHostName is rw = Any;
    has $.jf_testHomeHostNamePath is rw = Any;
    has $.jf_testHostName is rw = Any;
    has $.jf_testHostNamePath is rw = Any;
    has $.jf_imagePath is rw = Any;
    has $.jf_staticPath is rw = Any;
    has $.jf_categoryPath is rw = Any;
    has $.jf_inventoryControl is rw = Any;
    has $.jf_contextConfigurationInterface is rw = Any;
    has $.jf_subStores is rw = Any;
    has $.jf_tagLocation is rw = Any;
    has $.jf_packageLocation is rw = Any;
    has $.jf_ftp is rw = Any;
    has $.jf_ftpPath is rw = Any;
    has $.jf_ftpUserName is rw = Any;
    has $.jf_ftpPassword is rw = Any;
    has $.jf_testFtp is rw = Any;
    has $.jf_testFtpPath is rw = Any;
    has $.jf_testFtpUserName is rw = Any;
    has $.jf_testFtpPassword is rw = Any;
    has $.jf_timeCreated is rw = Any;
    has $.jf_lastModified is rw = Any;
    has $.jf_MINCHAR is rw = 0;
    has $.jf_MINSTORENAMELENGTH is rw = 0;
    has $.jf_MAXCHAR is rw = 0;
    has $.jf_EMPTY_STRING is rw = Any;
    has $.jf_ONE_EMPTY_STRING_ARRAY is rw = Any;

    submethod TWEAK() { $jci_StoreFront or org::allbinary::business::context::modules::storefront::StoreFront.jclinit; }

    method jclinit() {
        return if $jci_StoreFront;
        $jci_StoreFront = True;
        $jsf_StoreFront__RESOURCES = (JR.s(' Resources') ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR));
    }
    method jsget_RESOURCES() is rw { $jci_StoreFront or org::allbinary::business::context::modules::storefront::StoreFront.jclinit; $jsf_StoreFront__RESOURCES }

    method initFields_StoreFront() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_directory = JR.c('org::allbinary::logic::io::file::directory::Directory').getInstance_0();
        $!jf_stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_abPathUtil = JR.c('org::allbinary::logic::io::path::AbPathUtil').getInstance_0();
        $!jf_name = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_basketName = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_homeHostName = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_homeHostNamePath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_hostName = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_hostNamePath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_testHomeHostName = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_testHomeHostNamePath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_testHostName = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_testHostNamePath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_imagePath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_staticPath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_categoryPath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_inventoryControl = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_subStores = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_tagLocation = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_packageLocation = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_ftp = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_ftpPath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_ftpUserName = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_ftpPassword = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_testFtp = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_testFtpPath = $!jf_abPathUtil.jf_NO_ABPATH;
        $!jf_testFtpUserName = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_testFtpPassword = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_timeCreated = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_lastModified = $!jf_stringUtil.jf_EMPTY_STRING;
        $!jf_MINCHAR = 0;
        $!jf_MINSTORENAMELENGTH = 1;
        $!jf_MAXCHAR = 255;
        $!jf_EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        $!jf_ONE_EMPTY_STRING_ARRAY = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_ONE_EMPTY_STRING_ARRAY;
        self;
    }
    method jinit_StoreFront_0() {
        self.jinit_Object_0();
        self.initFields_StoreFront();
        $!jf_contextConfigurationInterface = JR.c('org::allbinary::business::context::configuration::ContextConfiguration').new.jinit_ContextConfiguration_0();
        self;
    }
    multi method jinit_StoreFront_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_StoreFront();
        self.getFormData_1(JR.c('org::allbinary::logic::communication::http::request::RequestParams').new.jinit_RequestParams_1($request).toHashMap_0());
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_EMAILLOGGING)) {
            $!jf_logUtil.putF_3('TWB- needs update for adding and updating context configuration - currently defaults to admin context config', self, 'StoreFront');
        }
        self.setContextConfigurationInterface_1(JR.c('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory').getInstance_0().getInstance_1('Admin'));
        self;
    }
    multi method jinit_StoreFront_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_StoreFront();
        self.getFormData_1($hashMap);
        my $domDocumentString = $hashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_CONFIGURATION);
        if ((!($domDocumentString).defined)) {
            my $document = JR.c('org::allbinary::data::tree::dom::document::DomDocumentHelper').create_1($domDocumentString);
            self.setContextConfigurationInterface_1(JR.c('org::allbinary::business::context::configuration::ContextConfigurationInterfaceFactory').getInstance_0().getInstance_1($document));
        }
        self;
    }
    method isColumn_1($columnName is copy) {
        if ((($columnName.compareTo_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME) == 0) || ($columnName.compareTo_1(JR.c('org::allbinary::business::user::UserData').jsget_MAINEMAIL) == 0))) {
            return True;
        } else {
            return False;
        }
    }
    method createPath_2($key is copy, $hashMap is copy) {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.create_3($!jf_EMPTY_STRING, $key, $hashMap), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method createPath_3($append is copy, $key is copy, $hashMap is copy) {
        return JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(self.create_3($append, $key, $hashMap), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method get_2($key is copy, $hashMap is copy) {
        return self.create_3($!jf_EMPTY_STRING, $key, $hashMap);
    }
    method create_3($append is copy, $key is copy, $hashMap is copy) {
        my $path = $hashMap.get_1($key);
        if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($path)) {
            return $!jf_EMPTY_STRING;
        } else {
            if (self.isColumn_1($path)) {
                return (JR.str($hashMap.get_1($path)) ~ JR.s($append));
            } else {
                return $path;
            }
        }
    }
    method getFormData_1($storeHashMap is copy) {
        my $storeFrontData = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0();
        $!jf_name = $storeHashMap.get_1($storeFrontData.jf_NAME);
        $!jf_basketName = $storeHashMap.get_1($storeFrontData.jf_NAME);
        $!jf_homeHostName = $storeHashMap.get_1($storeFrontData.jf_HOMEHOSTNAME);
        $!jf_homeHostNamePath = self.createPath_2($storeFrontData.jf_HOMEHOSTNAMEPATH, $storeHashMap);
        $!jf_hostName = $storeHashMap.get_1($storeFrontData.jf_HOSTNAME);
        $!jf_hostNamePath = self.createPath_2($storeFrontData.jf_HOSTNAMEPATH, $storeHashMap);
        $!jf_testHomeHostName = $storeHashMap.get_1($storeFrontData.jf_TESTHOMEHOSTNAME);
        $!jf_testHomeHostNamePath = self.createPath_2($storeFrontData.jf_TESTHOMEHOSTNAMEPATH, $storeHashMap);
        $!jf_testHostName = $storeHashMap.get_1($storeFrontData.jf_TESTHOSTNAME);
        $!jf_testHostNamePath = self.createPath_2($storeFrontData.jf_TESTHOSTNAMEPATH, $storeHashMap);
        $!jf_imagePath = self.createPath_3($jsf_StoreFront__RESOURCES, $storeFrontData.jf_IMAGEPATH, $storeHashMap);
        $!jf_staticPath = self.createPath_3((JR.s(' Products') ~ JR.s(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR)), $storeFrontData.jf_STATICPATH, $storeHashMap);
        $!jf_categoryPath = self.createPath_3($jsf_StoreFront__RESOURCES, $storeFrontData.jf_CATEGORYPATH, $storeHashMap);
        $!jf_inventoryControl = $storeHashMap.get_1($storeFrontData.jf_INVENTORYCONTROL);
        $!jf_subStores = $storeHashMap.get_1($storeFrontData.jf_SUBSTORES);
        $!jf_tagLocation = $storeHashMap.get_1($storeFrontData.jf_TAGLOCATION);
        $!jf_packageLocation = $storeHashMap.get_1($storeFrontData.jf_PACKAGELOCATION);
        $!jf_ftp = $storeHashMap.get_1($storeFrontData.jf_FTP);
        $!jf_ftpPath = self.createPath_2($storeFrontData.jf_FTPPATH, $storeHashMap);
        $!jf_ftpUserName = $storeHashMap.get_1($storeFrontData.jf_FTPUSERNAME);
        $!jf_ftpPassword = $storeHashMap.get_1($storeFrontData.jf_FTPPASSWORD);
        $!jf_testFtp = $storeHashMap.get_1($storeFrontData.jf_TESTFTP);
        $!jf_testFtpPath = self.createPath_2($storeFrontData.jf_TESTFTPPATH, $storeHashMap);
        $!jf_testFtpUserName = $storeHashMap.get_1($storeFrontData.jf_TESTFTPUSERNAME);
        $!jf_testFtpPassword = $storeHashMap.get_1($storeFrontData.jf_TESTFTPPASSWORD);
        $!jf_timeCreated = $storeHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_TIMECREATED);
        $!jf_lastModified = $storeHashMap.get_1(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED);
    }
    method isNameValid_0() {
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isValidRequired_3($!jf_name, $!jf_MINSTORENAMELENGTH, $!jf_MAXCHAR))) {
            return False;
        } else {
            my $isEscapedCharactersContained = False;
            my $storeNameEscaped = JR.c('org::apache::commons::lang3::StringEscapeUtils').escapeHtml3_1($!jf_name);
            if (($!jf_name.compareTo_1($storeNameEscaped) != 0)) {
                $isEscapedCharactersContained = True;
            }
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            my $isSpacesContained = False;
            if ($stringValidationUtil.containsSpaces_1($!jf_name)) {
                $isSpacesContained = True;
            }
            if (($isSpacesContained || $isEscapedCharactersContained)) {
                my $hashMap = JR.c('org::allbinary::logic::string::SpecialCharacterUtil').getHashMap_0();
                $hashMap.put_2([JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE,], $!jf_ONE_EMPTY_STRING_ARRAY);
                $!jf_name = JR.c('org::allbinary::logic::string::regex::replace::Replace').new.jinit_Replace_1($hashMap).all_1($!jf_name);
            }
        }
        return True;
    }
    method isValid_0() {
        my $valid = True;
        $valid = self.isNameValid_0();
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isValidRequired_3($!jf_basketName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_homeHostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_homeHostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_hostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_hostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHomeHostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHomeHostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_imagePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_staticPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_categoryPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_inventoryControl, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_subStores, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_tagLocation, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidRequired_3($!jf_packageLocation, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftp, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftpPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftpUserName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftpPassword, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtp, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtpPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtpUserName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtpPassword, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            $valid = False;
        }
        if (($valid.booleanValue_0() == True)) {
            return True;
        } else {
            return False;
        }
    }
    method nameValidationInfo_0() {
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isValidRequired_3($!jf_name, $!jf_MINCHAR, $!jf_MAXCHAR))) {
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1('Name is invalid. Must be < ');
            $stringBuffer.appendint_1($!jf_MAXCHAR);
            $stringBuffer.append_1(' and > 0 characters.<br>');
            return $stringBuffer.toString_0();
        }
        return $!jf_EMPTY_STRING;
    }
    method validationInfo_0() {
        {
            my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.append_1(self.nameValidationInfo_0());
            if ((!$stringValidationUtil.isValidRequired_3($!jf_basketName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1('Basket name is invalid. Must be < ');
                $stringBuffer.appendint_1($!jf_MAXCHAR);
                $stringBuffer.append_1(' and > 0 characters.<br>');
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_homeHostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1('Home host name is invalid. Must be < ');
                $stringBuffer.appendint_1($!jf_MAXCHAR);
                $stringBuffer.append_1(' and > 0 characters.<br>');
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_homeHostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1('Home host name path is invalid. Must be < ');
                $stringBuffer.appendint_1($!jf_MAXCHAR);
                $stringBuffer.append_1(' and > 0 characters.<br>');
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_hostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1('Host name is invalid. Must be < ');
                $stringBuffer.appendint_1($!jf_MAXCHAR);
                $stringBuffer.append_1(' and > 0 characters.<br>');
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_hostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1('Host name path is invalid. Must be < ');
                $stringBuffer.appendint_1($!jf_MAXCHAR);
                $stringBuffer.append_1(' and > 0 characters.<br>');
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHomeHostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test home host name is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHomeHostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test home host name path is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHostName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test host name is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testHostNamePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test host name path is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_imagePath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Image path is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_staticPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Static path is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_categoryPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Category path is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_inventoryControl, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Inventory control is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_subStores, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Sub stores is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_tagLocation, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Tag location is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidRequired_3($!jf_packageLocation, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Package location is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftp, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Ftp is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftpPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Ftp path is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftpUserName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Ftp username is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_ftpPassword, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Ftp password is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtp, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test ftp is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtpPath.toString_0(), $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test ftp Path is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtpUserName, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test ftp username is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            if ((!$stringValidationUtil.isValidNotRequired_3($!jf_testFtpPassword, $!jf_MINCHAR, $!jf_MAXCHAR))) {
                $stringBuffer.append_1((JR.s((JR.s('Test ftp password is invalid. Must be < ') ~ JR.str($!jf_MAXCHAR))) ~ JR.s(' and > 0 characters.<br>')));
            }
            return $stringBuffer.toString_0();
            CATCH { default {
                my $jcaughtN84149 = JR.caught($_);
                if (JR.instanceOf($jcaughtN84149, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN84149;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4('Failed to generate validation error info', self, 'validationInfo()', $e);
            }
            return 'Error Validating Form';
                } else {
                    JR.throw($jcaughtN84149);
                }
            } }
        }
    }
    method getTestHtmlPath_0() {
        return JR.arith('PLUS', JR.c('org::allbinary::globals::URLGLOBALS').getTestHtmlPath_0(), self.getCurrentHostNamePath_0());
    }
    method getCurrentHostName_0() {
        my $location = $!jf_EMPTY_STRING;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHostName_0();
        } else {
            $location = self.getHostName_0();
        }
        return $location;
    }
    method getCurrentHostNamePath_0() {
        my $location = $!jf_EMPTY_STRING;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHostNamePath_0();
        } else {
            $location = self.getHostNamePath_0();
        }
        return $location;
    }
    method getCurrentHomeHostName_0() {
        my $location = $!jf_EMPTY_STRING;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHomeHostName_0();
        } else {
            $location = self.getHomeHostName_0();
        }
        return $location;
    }
    method getCurrentHomeHostNamePath_0() {
        my $location = $!jf_EMPTY_STRING;
        if (JR.c('org::allbinary::globals::URLGLOBALS').isTestingMode_0()) {
            $location = self.getTestHomeHostNamePath_0();
        } else {
            $location = self.getHomeHostNamePath_0();
        }
        return $location;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getBasketName_0() {
        return $!jf_basketName;
    }
    method getHomeHostName_0() {
        return $!jf_homeHostName;
    }
    method getHomeHostNamePath_0() {
        return $!jf_homeHostNamePath.toString_0();
    }
    method getHostName_0() {
        return $!jf_hostName;
    }
    method getHostNamePath_0() {
        return $!jf_hostNamePath.toString_0();
    }
    method getTestHomeHostName_0() {
        return $!jf_testHomeHostName;
    }
    method getTestHomeHostNamePath_0() {
        return $!jf_testHomeHostNamePath.toString_0();
    }
    method getTestHostName_0() {
        return $!jf_testHostName;
    }
    method getTestHostNamePath_0() {
        return $!jf_testHostNamePath.toString_0();
    }
    method getStaticPath_0() {
        return $!jf_staticPath.toString_0();
    }
    method getCategoryPath_0() {
        return $!jf_categoryPath.toString_0();
    }
    method getInventoryControl_0() {
        return $!jf_inventoryControl;
    }
    method getSubStores_0() {
        {
            my $tokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SEMICOLON);
            my $subStoreVector = $tokenizer.getTokensFromString_2($!jf_subStores, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
            return $subStoreVector;
            CATCH { default {
                my $jcaughtN89037 = JR.caught($_);
                if (JR.instanceOf($jcaughtN89037, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN89037;
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN89037);
                }
            } }
        }
    }
    method getTagLocation_0() {
        return $!jf_tagLocation;
    }
    method getPackageLocation_0() {
        return $!jf_packageLocation;
    }
    method getFtp_0() {
        return $!jf_ftp;
    }
    method getFtpUserName_0() {
        return $!jf_ftpUserName;
    }
    method getFtpPassword_0() {
        return $!jf_ftpPassword;
    }
    method getTestFtp_0() {
        return $!jf_testFtp;
    }
    method getTestFtpUserName_0() {
        return $!jf_testFtpUserName;
    }
    method getTestFtpPassword_0() {
        return $!jf_testFtpPassword;
    }
    method getFtpPath_0() {
        return $!jf_ftpPath.toString_0();
    }
    method getTestFtpPath_0() {
        return $!jf_testFtpPath.toString_0();
    }
    method getTimeCreated_0() {
        return $!jf_timeCreated;
    }
    method getLastModified_0() {
        return $!jf_lastModified;
    }
    method setName_1($value is copy) {
        $!jf_name = $value;
    }
    method setBasketName_1($value is copy) {
        $!jf_basketName = $value;
    }
    method setHomeHostName_1($value is copy) {
        $!jf_homeHostName = $value;
    }
    method setHomeHostNamePath_1($value is copy) {
        $!jf_homeHostNamePath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setHostName_1($value is copy) {
        $!jf_hostName = $value;
    }
    method setHostNamePath_1($value is copy) {
        $!jf_hostNamePath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setTestHomeHostName_1($value is copy) {
        $!jf_testHomeHostName = $value;
    }
    method setTestHomeHostNamePath_1($value is copy) {
        $!jf_testHomeHostNamePath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setTestHostName_1($value is copy) {
        $!jf_testHostName = $value;
    }
    method setTestHostNamePath_1($value is copy) {
        $!jf_testHostNamePath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setImagePath_1($value is copy) {
        $!jf_imagePath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setStaticPath_1($value is copy) {
        $!jf_staticPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setCategoryPath_1($value is copy) {
        $!jf_categoryPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setSubStores_1($value is copy) {
        $!jf_subStores = $value;
    }
    method setTagLocation_1($value is copy) {
        $!jf_tagLocation = $value;
    }
    method setPackageLocation_1($value is copy) {
        $!jf_packageLocation = $value;
    }
    method setInventoryControl_1($value is copy) {
        $!jf_inventoryControl = $value;
    }
    method getPackageLocation_1($value is copy) {
        $!jf_packageLocation = $value;
    }
    method setFtp_1($value is copy) {
        $!jf_ftp = $value;
    }
    method setFtpUserName_1($value is copy) {
        $!jf_ftpUserName = $value;
    }
    method setFtpPassword_1($value is copy) {
        $!jf_ftpPassword = $value;
    }
    method setTestFtp_1($value is copy) {
        $!jf_testFtp = $value;
    }
    method setTestFtpUserName_1($value is copy) {
        $!jf_testFtpUserName = $value;
    }
    method setTestFtpPassword_1($value is copy) {
        $!jf_testFtpPassword = $value;
    }
    method setTimeCreated_1($value is copy) {
        $!jf_timeCreated = $value;
    }
    method setLastModified_1($value is copy) {
        $!jf_lastModified = $value;
    }
    method setFtpPath_1($value is copy) {
        $!jf_ftpPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method setTestFtpPath_1($value is copy) {
        $!jf_testFtpPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($value, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
    }
    method createDirectories_0() {
        my $storeAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.str(self.getCurrentHomeHostNamePath_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        if ((!$!jf_directory.create_1($storeAbPath))) {
            return False;
        }
        if ((!$!jf_directory.create_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(JR.arith('PLUS', $storeAbPath, self.getCategoryPath_0()), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING)))) {
            return False;
        }
        if ((!$!jf_directory.create_1(JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2(JR.arith('PLUS', $storeAbPath, self.getStaticPath_0()), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING)))) {
            return False;
        }
        return True;
    }
    method install_2($current is copy, $total is copy) {
        {
            if ((!self.createDirectories_0())) {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Unable to create store directories'));
            }
            my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
            $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_XSLPATH);
            my $viewPath = $stringBuffer.toString_0();
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($viewPath);
            $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_INSTALLPATH);
            my $fromDirectoryAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($viewPath);
            $stringBuffer.append_1('special');
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
            my $fromSpecialDirectoryAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            $stringBuffer.delete_2(0, $stringBuffer.length_0());
            $stringBuffer.append_1($viewPath);
            $stringBuffer.append_1(self.getName_0());
            $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
            my $toDirectoryAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
            if (($current == 0)) {
                if ((!$!jf_directory.create_1($toDirectoryAbPath))) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Unable to create store view directory: ') ~ JR.s($toDirectoryAbPath.toString_0()))));
                }
            }
            my $viewTotal = JR.idiv((JR.i32($total * 85)), 100);
            my $installTotal = JR.idiv((JR.i32($total * 93)), 100);
            if (($current < $viewTotal)) {
                my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFileFromAbPath_1($fromSpecialDirectoryAbPath);
                if ($file.isDirectory_0()) {
                    my $halfViewTotal = JR.idiv($viewTotal, 2);
                    if (($current < $halfViewTotal)) {
                        self.installViews_4($fromSpecialDirectoryAbPath, $toDirectoryAbPath, $current, $halfViewTotal);
                    } elsif (($current < $viewTotal)) {
                        self.installViews_4($fromDirectoryAbPath, $toDirectoryAbPath, JR.i32($current - $halfViewTotal), JR.i32($viewTotal - $halfViewTotal));
                    }
                } else {
                    self.installViews_4($fromDirectoryAbPath, $toDirectoryAbPath, $current, $viewTotal);
                }
            } elsif (($current < $installTotal)) {
                self.installResources_3($fromDirectoryAbPath, JR.i32($current - $viewTotal), JR.i32($installTotal - $viewTotal));
            } else {
                self.installMedia_3($fromDirectoryAbPath, JR.i32($current - $installTotal), JR.i32($total - $installTotal));
            }
            CATCH { default {
                my $jcaughtN92780 = JR.caught($_);
                if (JR.instanceOf($jcaughtN92780, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN92780;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'install()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN92780);
                }
            } }
        }
    }
    method installViews_4($fromDirectoryAbPath is copy, $toDirectoryAbPath is copy, $current is copy, $total is copy) {
        JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().copyDirectoryPortion_6($fromDirectoryAbPath, $toDirectoryAbPath, True, False, $current, $total);
    }
    method installResources_3($fromDirectoryAbPath is copy, $current is copy, $total is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($fromDirectoryAbPath.toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $stringBuffer.append_1('Resources');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        my $installCategoryAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        $stringBuffer.delete_2(0, $stringBuffer.length_0());
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getMainPath_0());
        $stringBuffer.append_1(self.getCurrentHomeHostNamePath_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $stringBuffer.append_1(self.getCategoryPath_0());
        my $categoryAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().copyDirectoryPortion_6($installCategoryAbPath, $categoryAbPath, True, False, $current, $total);
    }
    method installMedia_3($fromDirectoryAbPath is copy, $current is copy, $total is copy) {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($fromDirectoryAbPath.toString_0());
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        $stringBuffer.append_1(JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_TEMPLATEPATH);
        $stringBuffer.append_1('images');
        $stringBuffer.append_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        my $viewStoreImagesDirectoryAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2($stringBuffer.toString_0(), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        my $storeAbPath = JR.c('org::allbinary::logic::io::path::AbPath').new.jinit_AbPath_2((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.str(self.getCurrentHomeHostNamePath_0())), JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
        JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().copyDirectoryPortion_6($viewStoreImagesDirectoryAbPath, $storeAbPath, True, False, $current, $total);
    }
    method toVector_0() {
        my $dataVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $dataVector.add_1($!jf_name);
        $dataVector.add_1($!jf_homeHostName);
        $dataVector.add_1($!jf_homeHostNamePath.toString_0());
        $dataVector.add_1($!jf_hostName);
        $dataVector.add_1($!jf_hostNamePath.toString_0());
        $dataVector.add_1($!jf_testHomeHostName);
        $dataVector.add_1($!jf_testHomeHostNamePath.toString_0());
        $dataVector.add_1($!jf_testHostName);
        $dataVector.add_1($!jf_testHostNamePath.toString_0());
        $dataVector.add_1($!jf_imagePath.toString_0());
        $dataVector.add_1($!jf_staticPath.toString_0());
        $dataVector.add_1($!jf_categoryPath.toString_0());
        $dataVector.add_1($!jf_inventoryControl);
        my $contextConfigurationDomDocumentMapping = JR.c('org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping').new.jinit_ContextConfigurationDomDocumentMapping_1(self.getContextConfigurationInterface_0());
        $dataVector.add_1($contextConfigurationDomDocumentMapping.toDomDocumentString_0());
        $dataVector.add_1($!jf_subStores);
        $dataVector.add_1($!jf_tagLocation);
        $dataVector.add_1($!jf_packageLocation);
        $dataVector.add_1($!jf_ftp);
        $dataVector.add_1($!jf_ftpPath.toString_0());
        $dataVector.add_1($!jf_ftpUserName);
        $dataVector.add_1($!jf_ftpPassword);
        $dataVector.add_1($!jf_testFtp);
        $dataVector.add_1($!jf_testFtpPath.toString_0());
        $dataVector.add_1($!jf_testFtpUserName);
        $dataVector.add_1($!jf_testFtpPassword);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $dataVector.add_1($time);
        $dataVector.add_1($time);
        return $dataVector;
    }
    method toHashMap_0() {
        my $storeFrontData = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0();
        my $dataHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $dataHashMap.put_2($storeFrontData.jf_NAME, $!jf_name);
        $dataHashMap.put_2($storeFrontData.jf_HOMEHOSTNAME, $!jf_homeHostName);
        $dataHashMap.put_2($storeFrontData.jf_HOMEHOSTNAMEPATH, $!jf_homeHostNamePath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_HOSTNAME, $!jf_hostName);
        $dataHashMap.put_2($storeFrontData.jf_HOSTNAMEPATH, $!jf_hostNamePath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_TESTHOMEHOSTNAME, $!jf_testHomeHostName);
        $dataHashMap.put_2($storeFrontData.jf_TESTHOMEHOSTNAMEPATH, $!jf_testHomeHostNamePath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_TESTHOSTNAME, $!jf_testHostName);
        $dataHashMap.put_2($storeFrontData.jf_TESTHOSTNAMEPATH, $!jf_testHostNamePath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_IMAGEPATH, $!jf_imagePath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_STATICPATH, $!jf_staticPath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_CATEGORYPATH, $!jf_categoryPath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_INVENTORYCONTROL, $!jf_inventoryControl);
        my $contextConfigurationDomDocumentMapping = JR.c('org::allbinary::business::context::configuration::ContextConfigurationDomDocumentMapping').new.jinit_ContextConfigurationDomDocumentMapping_1(self.getContextConfigurationInterface_0());
        $dataHashMap.put_2($storeFrontData.jf_CONFIGURATION, $contextConfigurationDomDocumentMapping.toDomDocumentString_0());
        $dataHashMap.put_2($storeFrontData.jf_SUBSTORES, $!jf_subStores);
        $dataHashMap.put_2($storeFrontData.jf_TAGLOCATION, $!jf_tagLocation);
        $dataHashMap.put_2($storeFrontData.jf_PACKAGELOCATION, $!jf_packageLocation);
        $dataHashMap.put_2($storeFrontData.jf_FTP, $!jf_ftp);
        $dataHashMap.put_2($storeFrontData.jf_FTPPATH, $!jf_ftpPath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_FTPUSERNAME, $!jf_ftpUserName);
        $dataHashMap.put_2($storeFrontData.jf_FTPPASSWORD, $!jf_ftpPassword);
        $dataHashMap.put_2($storeFrontData.jf_TESTFTP, $!jf_testFtp);
        $dataHashMap.put_2($storeFrontData.jf_TESTFTPPATH, $!jf_testFtpPath.toString_0());
        $dataHashMap.put_2($storeFrontData.jf_TESTFTPUSERNAME, $!jf_testFtpUserName);
        $dataHashMap.put_2($storeFrontData.jf_TESTFTPPASSWORD, $!jf_testFtpPassword);
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $time = JR.newString($calendar.getTimeInMillis_0().toString_0());
        $dataHashMap.put_2(JR.c('org::allbinary::business::entry::EntryData').getInstance_0().jf_LASTMODIFIED, $time);
        return $dataHashMap;
    }
    method getKey_0() {
        return self.getName_0();
    }
    method getContextConfigurationInterface_0() {
        return $!jf_contextConfigurationInterface;
    }
    method setContextConfigurationInterface_1($contextConfigurationInterface is copy) {
        $!jf_contextConfigurationInterface = $contextConfigurationInterface;
    }
}


JR.register('org::allbinary::business::context::modules::storefront::StoreFront', org::allbinary::business::context::modules::storefront::StoreFront);

