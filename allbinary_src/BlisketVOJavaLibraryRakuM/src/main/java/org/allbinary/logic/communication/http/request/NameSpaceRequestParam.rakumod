# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_NameSpaceRequestParam;

class org::allbinary::logic::communication::http::request::NameSpaceRequestParam is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_nameSpaceVector is rw = Any;
    has $.jf_nameSpacePropertiesHashMap is rw = Any;
    has $.jf_value is rw = Any;

    submethod TWEAK() { $jci_NameSpaceRequestParam or org::allbinary::logic::communication::http::request::NameSpaceRequestParam.jclinit; }

    method jclinit() {
        return if $jci_NameSpaceRequestParam;
        $jci_NameSpaceRequestParam = True;
    }

    method initFields_NameSpaceRequestParam() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_NameSpaceRequestParam_2($nameSpace is copy, $value is copy) {
        self.jinit_Object_0();
        self.initFields_NameSpaceRequestParam();
        $!jf_nameSpaceVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_nameSpacePropertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $!jf_value = $value;
        my $beginIndex = $nameSpace.indexOf_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_NAME);
        if (($beginIndex < 0)) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Not a NameSpaceRequest'));
        }
        my $packages = $nameSpace.substring_1(JR.i32(JR.i32($beginIndex + JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_NAME.length_0()) + JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_SEP.length_0()));
        my $sepTokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_SEP);
        my $nameSpaceWithPropertiesVector = $sepTokenizer.getTokensFromString_2($packages, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s("\nSep Tokens: ") ~ JR.s($nameSpaceWithPropertiesVector.toString_0())), self, 'NameSpaceRequestParam()');
        }
        my $nameSpaceAndPropertiesTokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_PROPERTIES);
        my $packageIndex = 0;
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $index = 0;
        my $size = $nameSpaceWithPropertiesVector.size_0();
        while (($index < $size)) {
            my $nameSpaceWithProperties = $nameSpaceWithPropertiesVector.get_1(JR.postInc('INT', $index, 1));
            $list.clear_0();
            my $nameSpaceAndPropertiesVector = $nameSpaceAndPropertiesTokenizer.getTokensFromString_2($nameSpaceWithProperties, $list);
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3((JR.s("\nPackageName and PackageName Properties Tokens: ") ~ JR.s($nameSpaceAndPropertiesVector.toString_0())), self, 'NameSpaceRequestParam()');
            }
            if (($nameSpaceAndPropertiesVector.size_0() > 0)) {
                my $packageName = $nameSpaceAndPropertiesVector.get_1(0);
                if ((!($packageName).defined)) {
                    JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Package Name Is Null'));
                }
                $!jf_nameSpaceVector.add_1($packageName);
                if (($nameSpaceAndPropertiesVector.size_0() > 1)) {
                    my $properties = $nameSpaceAndPropertiesVector.get_1(1);
                    my $packagePropertiesHashMap = self.generatePackagePropertiesHashMap_1($properties);
                    $!jf_nameSpacePropertiesHashMap.put_2(JR.c('java::lang::Integer').toString_1($packageIndex), $packagePropertiesHashMap);
                }
                JR.inc('INT', $packageIndex, 1);
            }
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s('NameSpace: ') ~ JR.s($!jf_nameSpaceVector.toString_0())), self, 'NameSpaceRequestParam()');
        }
        self;
    }
    method getPackages_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s('NameSpace: ') ~ JR.s($!jf_nameSpaceVector.toString_0())), self, 'getPackages()');
        }
        return $!jf_nameSpaceVector;
    }
    method getPackageProperties_1($packageIndex is copy) {
        my $packagePropertiesHashMap = $!jf_nameSpacePropertiesHashMap.get_1(JR.c('java::lang::Integer').toString_1($packageIndex));
        if ((!($packagePropertiesHashMap).defined)) {
            $packagePropertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        }
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s('Package Properties: ') ~ JR.s($packagePropertiesHashMap.toString_0())), self, 'getPackagesProperties()');
        }
        return $packagePropertiesHashMap;
    }
    method getValue_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $!jf_logUtil.putF_3((JR.s("\nValue: ") ~ JR.s($!jf_value)), self, 'getValue()');
        }
        return $!jf_value;
    }
    method generatePackagePropertiesHashMap_1($properties is copy) {
        my $propertiesTokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::logic::communication::http::request::NameSpaceRequestParamData').jsget_PROPERTIESSEPARATOR);
        my $packagePropertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        my $propertyVector = $propertiesTokenizer.getTokensFromString_2($properties, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0());
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $propertyTokenizer = JR.c('org::allbinary::logic::string::tokens::Tokenizer').new.jinit_Tokenizer_1(JR.c('org::allbinary::logic::visual::dhtml::html::name::HtmlNameMathData').getInstance_0().jf_EQUALS);
        my $index = 0;
        my $size = $propertyVector.size_0();
        while (($index < $size)) {
            my $property = $propertyVector.get_1($index);
            $list.clear_0();
            my $propertyNameValueVector = $propertyTokenizer.getTokensFromString_2($property, $list);
            my $index2 = 0;
            while (($index2 < $propertyNameValueVector.size_0())) {
                my $propertyName = $propertyNameValueVector.get_1(JR.postInc('INT', $index2, 1));
                if (($propertyNameValueVector.size_0() > 1)) {
                    my $propertyValue = $propertyNameValueVector.get_1(JR.postInc('INT', $index2, 1));
                    if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                        $!jf_logUtil.putF_3((JR.s((JR.s((JR.s("\nProperty Name: ") ~ JR.s($propertyName))) ~ JR.s("\nProperty Value: "))) ~ JR.s($propertyValue)), self, 'generatePackagePropertiesHashMap()');
                    }
                    $packagePropertiesHashMap.put_2($propertyName, $propertyValue);
                } else {
                    $packagePropertiesHashMap.put_2($propertyName, JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING);
                }
            }
        }
        return $packagePropertiesHashMap;
    }
}


JR.register('org::allbinary::logic::communication::http::request::NameSpaceRequestParam', org::allbinary::logic::communication::http::request::NameSpaceRequestParam);

