# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http
use v6.d;
need JR;
need java::lang::Object;
my $jci_AcceptableResponseUtil;
my $jsf_AcceptableResponseUtil__instance = Any;

class org::allbinary::logic::communication::http::AcceptableResponseUtil is java::lang::Object {
    has $.jf_candidateVector is rw = Any;
    has $.jf_tagNameVector is rw = Any;

    submethod TWEAK() { $jci_AcceptableResponseUtil or org::allbinary::logic::communication::http::AcceptableResponseUtil.jclinit; }

    method jclinit() {
        return if $jci_AcceptableResponseUtil;
        $jci_AcceptableResponseUtil = True;
        $jsf_AcceptableResponseUtil__instance = JR.c('org::allbinary::logic::communication::http::AcceptableResponseUtil').new.jinit_AcceptableResponseUtil_0();
        JR.c('org::allbinary::TsUtil').getInstance_0().hashCode_1(JR.c('org::allbinary::logic::communication::http::AcceptableResponseFactory').getInstance_0().jf_HTML);
    }
    method jsget_instance() is rw { $jci_AcceptableResponseUtil or org::allbinary::logic::communication::http::AcceptableResponseUtil.jclinit; $jsf_AcceptableResponseUtil__instance }

    method initFields_AcceptableResponseUtil() {
        $!jf_candidateVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $!jf_tagNameVector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }

    method jinit_AcceptableResponseUtil_0() {
        self.jinit_Object_0();
        self.initFields_AcceptableResponseUtil();
        self;
    }
    method getInstance_0() {
        $jci_AcceptableResponseUtil or org::allbinary::logic::communication::http::AcceptableResponseUtil.jclinit;
        return $jsf_AcceptableResponseUtil__instance;
    }
    
    method get_1($index is copy) {
        return $!jf_candidateVector.get_1($index);
    }
    method getTagName_1($index is copy) {
        return $!jf_tagNameVector.get_1($index);
    }
    method size_0() {
        return $!jf_candidateVector.size_0();
    }
}


JR.register('org::allbinary::logic::communication::http::AcceptableResponseUtil', org::allbinary::logic::communication::http::AcceptableResponseUtil);

