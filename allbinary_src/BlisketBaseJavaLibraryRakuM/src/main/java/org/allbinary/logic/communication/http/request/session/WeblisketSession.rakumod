# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request.session
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface;
my $jci_WeblisketSession;

class org::allbinary::logic::communication::http::request::session::WeblisketSession is java::lang::Object does org::allbinary::logic::communication::http::request::session::WeblisketSessionInterface {
    has $.jf_session is rw = Any;

    submethod TWEAK() { $jci_WeblisketSession or org::allbinary::logic::communication::http::request::session::WeblisketSession.jclinit; }

    method jclinit() {
        return if $jci_WeblisketSession;
        $jci_WeblisketSession = True;
    }

    method initFields_WeblisketSession() {
        self;
    }
    multi method jinit_WeblisketSession_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_WeblisketSession_2($hashMap, $pageContext.getRequest_0());
        self;
    }
    multi method jinit_WeblisketSession_2($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }, $httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_WeblisketSession();
        my $propertiesHashMap = $hashMap;
        my $request = $httpServletRequest;
        $!jf_session = $request.getSession_1(True);
        if ((!(self.getStoreName_0()).defined)) {
            self.setStoreName_1($propertiesHashMap.get_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME));
        }
        self;
    }
    method getId_0() {
        return $!jf_session.getId_0();
    }
    method setPassword_1($password is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD, $password);
    }
    method setUserName_1($userName is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME, $userName);
    }
    method setPaymentMethod_1($value is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0(), $value);
    }
    method setAuthenticated_0() {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_AUTHENTICATED, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_TRUE_STRING);
    }
    method setRole_1($aRole is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0(), $aRole);
    }
    method setAttempts_1($value is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_ATTEMPTS, $value);
    }
    method setTimeout_1($value is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_TIMEOUT, $value);
    }
    method setStoreName_1($value is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $value);
    }
    method getWebAppPath_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_WEBAPPPATH);
    }
    method getUserName_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
    }
    method getPassword_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::business::user::UserData').jsget_PASSWORD);
    }
    method getPaymentMethod_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0());
    }
    method getAuthentication_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_AUTHENTICATED);
    }
    method getAttempts_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_ATTEMPTS);
    }
    method getTimeout_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_TIMEOUT);
    }
    method getStoreName_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME);
    }
    method getRole_0() {
        my $userRole = $!jf_session.getAttribute_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0());
        if ((($userRole).defined)) {
            return JR.c('org::allbinary::business::user::role::UserRoleB').getRole_1($userRole.getBasicUserRole_0().getRole_0());
        } else {
            return Any;
        }
    }
    method getOrder_0() {
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getStoreName_0());
        my $basketName = $storeFrontInterface.getBasketName_0();
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($basketName))) {
            my $orderInterface = $!jf_session.getAttribute_1($basketName);
            if ((!($orderInterface).defined)) {
                $orderInterface = JR.c('org::allbinary::business::user::commerce::inventory::order::Order').new.jinit_Order_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::Basket').new.jinit_Basket_0());
            }
            $!jf_session.setAttribute_2($basketName, $orderInterface);
            return $orderInterface;
        } else {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('Basket Name Not Found'));
        }
    }
    method setAuthenticated_1($value is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_AUTHENTICATED, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE_STRING);
    }
    method clear_0() {
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_AUTHENTICATED);
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_TIMEOUT);
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::business::user::role::UserRoleData').jsget_NAME.toString_0());
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
    }
    method getCreationTime_0() {
        return $!jf_session.getCreationTime_0();
    }
    method getLastAccessedTime_0() {
        return $!jf_session.getLastAccessedTime_0();
    }
    method removeBasket_0() {
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getStoreName_0());
        my $basketName = $storeFrontInterface.getBasketName_0();
        if ((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($basketName))) {
            $!jf_session.removeAttribute_1($basketName);
        }
    }
}


JR.register('org::allbinary::logic::communication::http::request::session::WeblisketSession', org::allbinary::logic::communication::http::request::session::WeblisketSession);

