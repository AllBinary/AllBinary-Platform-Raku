# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request.session
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicWeblisketSession;

class org::allbinary::logic::communication::http::request::session::BasicWeblisketSession is java::lang::Object {
    has $.jf_session is rw = Any;
    has $.jf_pageContext is rw = Any;

    submethod TWEAK() { $jci_BasicWeblisketSession or org::allbinary::logic::communication::http::request::session::BasicWeblisketSession.jclinit; }

    method jclinit() {
        return if $jci_BasicWeblisketSession;
        $jci_BasicWeblisketSession = True;
    }

    method initFields_BasicWeblisketSession() {
        self;
    }
    method jinit_BasicWeblisketSession_1($pageContext is copy) {
        self.jinit_Object_0();
        self.initFields_BasicWeblisketSession();
        $!jf_pageContext = $pageContext;
        my $request = $pageContext.getRequest_0();
        $!jf_session = $request.getSession_1(True);
        self;
    }
    method setRole_1($aRole is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::business::user::role::BasicUserRoleData').jsget_NAME.toString_0(), $aRole);
    }
    method getRole_0() {
        return $!jf_session.getAttribute_1(JR.c('org::allbinary::business::user::role::BasicUserRoleData').jsget_NAME.toString_0());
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
    method setAuthenticated_1($value is copy) {
        $!jf_session.setAttribute_2(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_AUTHENTICATED, JR.c('org::allbinary::logic::java::bool::BooleanFactory').getInstance_0().jf_FALSE_STRING);
    }
    method clear_0() {
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_AUTHENTICATED);
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::logic::communication::http::request::session::WeblisketSessionData').jsget_TIMEOUT);
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::business::user::role::BasicUserRoleData').jsget_NAME.toString_0());
        $!jf_session.removeAttribute_1(JR.c('org::allbinary::business::user::UserData').jsget_USERNAME);
    }
    method getCreationTime_0() {
        return $!jf_session.getCreationTime_0();
    }
    method getLastAccessedTime_0() {
        my $lastAccessedTime = $!jf_session.getLastAccessedTime_0();
        return $lastAccessedTime;
    }
}


JR.register('org::allbinary::logic::communication::http::request::session::BasicWeblisketSession', org::allbinary::logic::communication::http::request::session::BasicWeblisketSession);

