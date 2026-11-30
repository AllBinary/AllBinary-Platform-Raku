# Generated Code Do Not Modify
# package org.allbinary.business.user.address
use v6.d;
need JR;
need java::lang::Object;
my $jci_StreetAddress;

class org::allbinary::business::user::address::StreetAddress is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_name is rw = Any;
    has $.jf_street is rw = Any;
    has $.jf_city is rw = Any;
    has $.jf_state is rw = Any;
    has $.jf_code is rw = Any;
    has $.jf_country is rw = Any;
    has $.jf_isDefault is rw = False;

    submethod TWEAK() { $jci_StreetAddress or org::allbinary::business::user::address::StreetAddress.jclinit; }

    method jclinit() {
        return if $jci_StreetAddress;
        $jci_StreetAddress = True;
    }

    method initFields_StreetAddress() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_isDefault = False;
        self;
    }
    method jinit_StreetAddress_0() {
        self.jinit_Object_0();
        self.initFields_StreetAddress();
        self;
    }
    multi method jinit_StreetAddress_1($node is copy where { !.defined || JR.instanceOf($_, JR.c('org::w3c::dom::Node')) }) {
        self.jinit_Object_0();
        self.initFields_StreetAddress();
        my $nameNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME, $node.getChildNodes_0());
        $!jf_name = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($nameNode);
        my $streetNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STREET, $node.getChildNodes_0());
        $!jf_street = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($streetNode);
        my $cityNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CITY, $node.getChildNodes_0());
        $!jf_city = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($cityNode);
        my $stateNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATE, $node.getChildNodes_0());
        $!jf_state = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($stateNode);
        my $codeNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CODE, $node.getChildNodes_0());
        $!jf_code = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($codeNode);
        my $countryNode = JR.c('org::allbinary::data::tree::dom::DomSearchHelper').getNode_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_COUNTRY, $node.getChildNodes_0());
        $!jf_country = JR.c('org::allbinary::data::tree::dom::DomNodeHelper').getTextNodeValue_1($countryNode);
        self.log_0();
        self;
    }
    multi method jinit_StreetAddress_1($streetAddress is copy where { !.defined || JR.instanceOf($_, JR.c('org::allbinary::business::user::address::StreetAddress')) }) {
        self.jinit_Object_0();
        self.initFields_StreetAddress();
        $!jf_id = $streetAddress.getId_0();
        $!jf_name = $streetAddress.getName_0();
        $!jf_street = $streetAddress.getStreet_0();
        $!jf_city = $streetAddress.getCity_0();
        $!jf_state = $streetAddress.getState_0();
        $!jf_code = $streetAddress.getCode_0();
        $!jf_country = $streetAddress.getCountry_0();
        $!jf_isDefault = $streetAddress.isDefault_0();
        self.log_0();
        self;
    }
    multi method jinit_StreetAddress_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_StreetAddress();
        self.setId_1($request.getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID));
        self.setName_1($request.getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME));
        self.setStreet_1($request.getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STREET));
        self.setCity_1($request.getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CITY));
        self.setState_1($request.getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATE));
        self.setCode_1($request.getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CODE));
        self.setCountry_1($request.getParameter_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_COUNTRY));
        self.log_0();
        self;
    }
    method jinit_StreetAddress_6($name is copy, $street is copy, $city is copy, $state is copy, $code is copy, $country is copy) {
        self.jinit_Object_0();
        self.initFields_StreetAddress();
        $!jf_name = $name;
        $!jf_street = $street;
        $!jf_city = $city;
        $!jf_state = $state;
        $!jf_code = $code;
        $!jf_country = $country;
        self.log_0();
        self;
    }
    multi method jinit_StreetAddress_1($address is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_StreetAddress();
        $!jf_id = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID);
        $!jf_name = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME);
        $!jf_street = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STREET);
        $!jf_city = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CITY);
        $!jf_state = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATE);
        $!jf_code = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CODE);
        $!jf_country = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_COUNTRY);
        my $def = $address.get_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT);
        if (((($def).defined) && ($def.compareTo_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_DEFAULT) == 0))) {
            $!jf_isDefault = True;
        } else {
            $!jf_isDefault = False;
        }
        self.log_0();
        self;
    }
    method log_0() {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGING)) {
            $!jf_logUtil.putF_3((JR.s("Created Address: \n") ~ JR.str(self.toHashMap_0())), self, 'log');
        }
    }
    method setId_1($id is copy) {
        $!jf_id = $id;
    }
    method setName_1($name is copy) {
        $!jf_name = $name;
    }
    method setStreet_1($value is copy) {
        $!jf_street = $value;
    }
    method setCity_1($value is copy) {
        $!jf_city = $value;
    }
    method setState_1($value is copy) {
        $!jf_state = $value;
    }
    method setCode_1($value is copy) {
        $!jf_code = $value;
    }
    method setCountry_1($value is copy) {
        $!jf_country = $value;
    }
    method getName_0() {
        return $!jf_name;
    }
    method getStreet_0() {
        return $!jf_street;
    }
    method getCity_0() {
        return $!jf_city;
    }
    method getState_0() {
        return $!jf_state;
    }
    method getCode_0() {
        return $!jf_code;
    }
    method getCountry_0() {
        return $!jf_country;
    }
    method getId_0() {
        return $!jf_id;
    }
    method isDefault_0() {
        return $!jf_isDefault;
    }
    method isEmpty_0() {
        my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if (((((((((((((!(self.getName_0()).defined) && (self.getName_0().compareTo_1($EMPTY_STRING) == 0)) && (!(self.getStreet_0()).defined)) && (self.getStreet_0().compareTo_1($EMPTY_STRING) == 0)) && (!(self.getCity_0()).defined)) && (self.getCity_0().compareTo_1($EMPTY_STRING) == 0)) && (!(self.getState_0()).defined)) && (self.getState_0().compareTo_1($EMPTY_STRING) == 0)) && (!(self.getCode_0()).defined)) && (self.getCode_0().compareTo_1($EMPTY_STRING) == 0)) && (!(self.getCountry_0()).defined)) && (self.getCountry_0().compareTo_1($EMPTY_STRING) == 0))) {
            return True;
        }
        return False;
    }
    method isValid_0() {
        my $EMPTY_STRING = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
        if (((((((((((((!(self.getName_0()).defined) || (self.getName_0().compareTo_1($EMPTY_STRING) == 0)) || (!(self.getStreet_0()).defined)) || (self.getStreet_0().compareTo_1($EMPTY_STRING) == 0)) || (!(self.getCity_0()).defined)) || (self.getCity_0().compareTo_1($EMPTY_STRING) == 0)) || (!(self.getState_0()).defined)) || (self.getState_0().compareTo_1($EMPTY_STRING) == 0)) || (!(self.getCode_0()).defined)) || (self.getCode_0().compareTo_1($EMPTY_STRING) == 0)) || (!(self.getCountry_0()).defined)) || (self.getCountry_0().compareTo_1($EMPTY_STRING) == 0))) {
            return False;
        }
        return True;
    }
    method validationInfo_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Address Failed To Validate - All fields must contain data.<br></br>');
        my $stringValidationUtil = JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0();
        if ((!$stringValidationUtil.isValidRequired_3(self.getName_0(), JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MIN, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MAX))) {
            $stringBuffer.append_1('Please enter a valid name');
            $stringBuffer.append_1('<br></br>');
        }
        if ((!$stringValidationUtil.isValidRequired_3(self.getStreet_0(), JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MIN, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MAX))) {
            $stringBuffer.append_1('Please enter a valid street');
            $stringBuffer.append_1('<br></br>');
        }
        if ((!$stringValidationUtil.isValidRequired_3(self.getCity_0(), JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MIN, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MAX))) {
            $stringBuffer.append_1('Please enter a valid city');
            $stringBuffer.append_1('<br></br>');
        }
        if ((!$stringValidationUtil.isValidRequired_3(self.getState_0(), JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MIN, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MAX))) {
            $stringBuffer.append_1('Please enter a valid state');
            $stringBuffer.append_1('<br></br>');
        }
        if ((!$stringValidationUtil.isValidRequired_3(self.getCode_0(), JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MIN, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MAX))) {
            $stringBuffer.append_1('Please enter a valid zipcode');
            $stringBuffer.append_1('<br></br>');
        }
        if ((!$stringValidationUtil.isValidRequired_3(self.getCountry_0(), JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MIN, JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_MAX))) {
            $stringBuffer.append_1('Please enter a valid country');
            $stringBuffer.append_1('<br></br>');
        }
        return $stringBuffer.toString_0();
    }
    method toValidationInfoDoc_0() {
        return Any;
    }
    method toValidationInfoNode_1($document is copy) {
        {
            my $node = $document.createElement_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_FORM);
            $node.appendChild_1(self.toXmlNode_1($document));
            return $node;
            CATCH { default {
                my $jcaughtN76846 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76846, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76846;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLLOGGINGERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, 'toValidationInfoNode', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN76846);
                }
            } }
        }
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ID, $!jf_id);
        $hashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_NAME, $!jf_name);
        $hashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STREET, $!jf_street);
        $hashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CITY, $!jf_city);
        $hashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_STATE, $!jf_state);
        $hashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_CODE, $!jf_code);
        $hashMap.put_2(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_COUNTRY, $!jf_country);
        return $hashMap;
    }
    method toXmlNode_1($document is copy) {
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $hashMap = self.toHashMap_0();
        my $keySet = $hashMap.keySet_0();
        my $keyArray = $keySet.toArray_0();
        my $size = $keyArray.elems;
        my $node = $document.createElement_1(JR.c('org::allbinary::business::user::address::StreetAddressData').jsget_ADDRESS);
        {
            my $i = 0;
            loop (; ($i < $size); JR.inc('INT', $i, 1)) {
            my $name = $keyArray[$i];
            my $value = $stringUtil.getNonNull_1($hashMap.get_1($name));
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::business::user::address::StreetAddress', org::allbinary::business::user::address::StreetAddress);

