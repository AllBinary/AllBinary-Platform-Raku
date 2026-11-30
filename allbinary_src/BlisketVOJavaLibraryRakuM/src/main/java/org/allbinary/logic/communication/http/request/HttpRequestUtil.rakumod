# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_HttpRequestUtil;
my $jsf_HttpRequestUtil__instance = Any;

class org::allbinary::logic::communication::http::request::HttpRequestUtil is java::lang::Object {

    submethod TWEAK() { $jci_HttpRequestUtil or org::allbinary::logic::communication::http::request::HttpRequestUtil.jclinit; }

    method jclinit() {
        return if $jci_HttpRequestUtil;
        $jci_HttpRequestUtil = True;
        $jsf_HttpRequestUtil__instance = JR.c('org::allbinary::logic::communication::http::request::HttpRequestUtil').new.jinit_HttpRequestUtil_0();
    }
    method jsget_instance() is rw { $jci_HttpRequestUtil or org::allbinary::logic::communication::http::request::HttpRequestUtil.jclinit; $jsf_HttpRequestUtil__instance }

    method initFields_HttpRequestUtil() {
        self;
    }
    method getInstance_0() {
        $jci_HttpRequestUtil or org::allbinary::logic::communication::http::request::HttpRequestUtil.jclinit;
        return $jsf_HttpRequestUtil__instance;
    }
    method jinit_HttpRequestUtil_0() {
        self.jinit_Object_0();
        self.initFields_HttpRequestUtil();
        self;
    }
    method getLastSeparatorIndex_1($requestPath is copy) {
        my $beginIndex = $requestPath.lastIndexOf_1(JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0().jf_SEPARATOR);
        if (($beginIndex < 0)) {
            $beginIndex = $requestPath.lastIndexOf_1("\\");
        }
        return $beginIndex;
    }
    method generateFileName_1($requestPath is copy) {
        my $beginIndex = self.getLastSeparatorIndex_1($requestPath);
        if (($beginIndex < 0)) {
            return $requestPath;
        } else {
            return $requestPath.substring_1(JR.i32($beginIndex + 1));
        }
    }
}


JR.register('org::allbinary::logic::communication::http::request::HttpRequestUtil', org::allbinary::logic::communication::http::request::HttpRequestUtil);

