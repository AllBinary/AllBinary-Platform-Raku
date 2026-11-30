# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request.session
use v6.d;
need JR;
need java::lang::Object;
my $jci_WeblisketSessionData;
my $jsf_WeblisketSessionData__INVALIDATESESSION = 'SESSION_INVALIDATE_SESSION';
my $jsf_WeblisketSessionData__ATTEMPTS = 'SESSION_ATTEMPTS';
my $jsf_WeblisketSessionData__TIMEOUT = 'SESSION_TIMEOUT';
my $jsf_WeblisketSessionData__REMOVABLEUSERNAME = 'SESSION_REMOVABLE_USER_NAME';
my $jsf_WeblisketSessionData__REMOVABLEPASSWORD = 'SESSION_REMOVABLE_PASSWORD';
my $jsf_WeblisketSessionData__REMOVABLENEWPASSWORD = 'SESSION_REMOVABLE_NEW_PASSWORD';
my $jsf_WeblisketSessionData__REMOVABLEREENTERNEWPASSWORD = 'SESSION_REMOVABLE_REENTER_NEW_PASSWORD';
my $jsf_WeblisketSessionData__AUTHENTICATED = 'SESSION_AUTHENTICATED';

class org::allbinary::logic::communication::http::request::session::WeblisketSessionData is java::lang::Object {

    submethod TWEAK() { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; }

    method jclinit() {
        return if $jci_WeblisketSessionData;
        $jci_WeblisketSessionData = True;
    }
    method jsget_INVALIDATESESSION() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__INVALIDATESESSION }
    method jsget_ATTEMPTS() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__ATTEMPTS }
    method jsget_TIMEOUT() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__TIMEOUT }
    method jsget_REMOVABLEUSERNAME() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__REMOVABLEUSERNAME }
    method jsget_REMOVABLEPASSWORD() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__REMOVABLEPASSWORD }
    method jsget_REMOVABLENEWPASSWORD() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__REMOVABLENEWPASSWORD }
    method jsget_REMOVABLEREENTERNEWPASSWORD() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__REMOVABLEREENTERNEWPASSWORD }
    method jsget_AUTHENTICATED() is rw { $jci_WeblisketSessionData or org::allbinary::logic::communication::http::request::session::WeblisketSessionData.jclinit; $jsf_WeblisketSessionData__AUTHENTICATED }

    method initFields_WeblisketSessionData() {
        self;
    }
    method jinit_WeblisketSessionData_0() {
        self.jinit_Object_0();
        self.initFields_WeblisketSessionData();
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::request::session::WeblisketSessionData', org::allbinary::logic::communication::http::request::session::WeblisketSessionData);

