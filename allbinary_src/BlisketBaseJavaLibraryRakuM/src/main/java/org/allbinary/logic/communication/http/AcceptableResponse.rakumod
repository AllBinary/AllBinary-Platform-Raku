# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
use v6.d;
need JR;
need java::lang::Object;
my $jci_AcceptableResponse;

class org::allbinary::logic::communication::http::AcceptableResponse is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_AcceptableResponse or org::allbinary::logic::communication::http::AcceptableResponse.jclinit; }

    method jclinit() {
        return if $jci_AcceptableResponse;
        $jci_AcceptableResponse = True;
    }

    method initFields_AcceptableResponse() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_AcceptableResponse_3($candidate is copy, $tagName is copy, $index is copy) {
        self.jinit_Object_0();
        self.initFields_AcceptableResponse();
        $!jf_logUtil.putF_3($tagName, self, $!jf_commonStrings.jf_CONSTRUCTOR);
        my $acceptableResponseUtil = JR.c('org::allbinary::logic::communication::http::AcceptableResponseUtil').getInstance_0();
        $acceptableResponseUtil.jf_candidateVector.addAt_2($index, $candidate);
        $acceptableResponseUtil.jf_tagNameVector.addAt_2($index, $tagName);
        self;
    }
}


JR.register('org::allbinary::logic::communication::http::AcceptableResponse', org::allbinary::logic::communication::http::AcceptableResponse);

