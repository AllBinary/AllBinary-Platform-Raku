# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
use v6.d;
need JR;
need java::lang::Object;
my $jci_AcceptableResponseFactory;
my $jsf_AcceptableResponseFactory__instance = Any;

class org::allbinary::logic::communication::http::AcceptableResponseFactory is java::lang::Object {
    has $.jf_HTML is rw = Any;
    has $.jf_WML is rw = Any;
    has $.jf_VXML is rw = Any;

    submethod TWEAK() { $jci_AcceptableResponseFactory or org::allbinary::logic::communication::http::AcceptableResponseFactory.jclinit; }

    method jclinit() {
        return if $jci_AcceptableResponseFactory;
        $jci_AcceptableResponseFactory = True;
        $jsf_AcceptableResponseFactory__instance = JR.c('org::allbinary::logic::communication::http::AcceptableResponseFactory').new.jinit_AcceptableResponseFactory_0();
    }
    method jsget_instance() is rw { $jci_AcceptableResponseFactory or org::allbinary::logic::communication::http::AcceptableResponseFactory.jclinit; $jsf_AcceptableResponseFactory__instance }

    method initFields_AcceptableResponseFactory() {
        $!jf_HTML = JR.c('org::allbinary::logic::communication::http::AcceptableResponse').new.jinit_AcceptableResponse_3('text/html', 'html', 0);
        $!jf_WML = JR.c('org::allbinary::logic::communication::http::AcceptableResponse').new.jinit_AcceptableResponse_3('text/wml', 'wml', 1);
        $!jf_VXML = JR.c('org::allbinary::logic::communication::http::AcceptableResponse').new.jinit_AcceptableResponse_3('text/vxml', 'vxml', 2);
        self;
    }

    method jinit_AcceptableResponseFactory_0() {
        self.jinit_Object_0();
        self.initFields_AcceptableResponseFactory();
        self;
    }
    method getInstance_0() {
        $jci_AcceptableResponseFactory or org::allbinary::logic::communication::http::AcceptableResponseFactory.jclinit;
        return $jsf_AcceptableResponseFactory__instance;
    }
}


JR.register('org::allbinary::logic::communication::http::AcceptableResponseFactory', org::allbinary::logic::communication::http::AcceptableResponseFactory);

