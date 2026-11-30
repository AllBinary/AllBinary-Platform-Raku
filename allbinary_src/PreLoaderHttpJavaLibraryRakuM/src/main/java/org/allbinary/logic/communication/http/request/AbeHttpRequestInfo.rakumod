# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbeHttpRequestInfo;

class org::allbinary::logic::communication::http::request::AbeHttpRequestInfo is java::lang::Object {
    has $.jf_NAME is rw = Any;
    has $.jf_abeHttpRequestInfoData is rw = Any;
    has $.jf_commonSeps is rw = Any;
    has $.jf_httpUserAgent is rw = Any;
    has $.jf_remoteAddress is rw = Any;
    has $.jf_remoteHost is rw = Any;
    has $.jf_remoteHostByAddr is rw = Any;
    has $.jf_remotePort is rw = Any;
    has $.jf_requestedFilePath is rw = Any;

    submethod TWEAK() { $jci_AbeHttpRequestInfo or org::allbinary::logic::communication::http::request::AbeHttpRequestInfo.jclinit; }

    method jclinit() {
        return if $jci_AbeHttpRequestInfo;
        $jci_AbeHttpRequestInfo = True;
    }

    method initFields_AbeHttpRequestInfo() {
        $!jf_NAME = 'AbeHttpRequestInfo';
        $!jf_abeHttpRequestInfoData = JR.c('org::allbinary::logic::communication::http::request::AbeHttpRequestInfoData').getInstance_0();
        $!jf_commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        self;
    }
    multi method jinit_AbeHttpRequestInfo_1($hashMap is copy where { !.defined || JR.instanceOf($_, JR.c('java::util::HashMap')) }) {
        self.jinit_Object_0();
        self.initFields_AbeHttpRequestInfo();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_httpUserAgent = $stringUtil.getNonNull_1($hashMap.get_1($!jf_abeHttpRequestInfoData.jf_HTTP_USER_AGENT));
        $!jf_remoteAddress = $stringUtil.getNonNull_1($hashMap.get_1($!jf_abeHttpRequestInfoData.jf_REMOTE_ADDRESS));
        $!jf_remoteHost = $stringUtil.getNonNull_1($hashMap.get_1($!jf_abeHttpRequestInfoData.jf_REMOTE_HOST));
        $!jf_remoteHostByAddr = $stringUtil.getNonNull_1($hashMap.get_1($!jf_abeHttpRequestInfoData.jf_REMOTE_HOST_BY_ADDRESS));
        $!jf_remotePort = $stringUtil.getNonNull_1($hashMap.get_1($!jf_abeHttpRequestInfoData.jf_REMOTE_PORT));
        $!jf_requestedFilePath = $stringUtil.getNonNull_1($hashMap.get_1($!jf_abeHttpRequestInfoData.jf_REQUEST_FILE_PATH));
        self;
    }
    multi method jinit_AbeHttpRequestInfo_1($httpServletRequest is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_Object_0();
        self.initFields_AbeHttpRequestInfo();
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        $!jf_httpUserAgent = $stringUtil.jf_EMPTY_STRING;
        my $enumuration = $httpServletRequest.getHeaderNames_0();
        while ($enumuration.hasMoreElements_0()) {
            my $key = $enumuration.nextElement_0();
            my $value = $httpServletRequest.getHeader_1($key);
            if (($key.indexOf_1('user') >= 0)) {
                $!jf_httpUserAgent = (JR.s((JR.s((JR.s('key: ') ~ JR.s($key))) ~ JR.s(' value: '))) ~ JR.s($value));
            }
        }
        $!jf_remoteHostByAddr = $stringUtil.jf_EMPTY_STRING;
        $!jf_remoteAddress = $httpServletRequest.getRemoteAddr_0();
        $!jf_remoteHost = $httpServletRequest.getRemoteHost_0();
        $!jf_requestedFilePath = $httpServletRequest.getServletPath_0();
        $!jf_remotePort = JR.c('java::lang::Integer').toString_1($httpServletRequest.getRemotePort_0());
        self;
    }
    method toHashMap_0() {
        my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        $hashMap.put_2($!jf_abeHttpRequestInfoData.jf_HTTP_USER_AGENT, $!jf_httpUserAgent);
        $hashMap.put_2($!jf_abeHttpRequestInfoData.jf_REMOTE_ADDRESS, $!jf_remoteAddress);
        $hashMap.put_2($!jf_abeHttpRequestInfoData.jf_REMOTE_HOST, $!jf_remoteHost);
        $hashMap.put_2($!jf_abeHttpRequestInfoData.jf_REMOTE_HOST_BY_ADDRESS, $!jf_remoteHostByAddr);
        $hashMap.put_2($!jf_abeHttpRequestInfoData.jf_REMOTE_PORT, $!jf_remotePort);
        $hashMap.put_2($!jf_abeHttpRequestInfoData.jf_REQUEST_FILE_PATH, $!jf_requestedFilePath);
        return $hashMap;
    }
    method toVector_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        $vector.add_1($!jf_httpUserAgent);
        $vector.add_1($!jf_remoteAddress);
        $vector.add_1($!jf_remoteHost);
        $vector.add_1($!jf_remoteHostByAddr);
        $vector.add_1($!jf_remotePort);
        $vector.add_1($!jf_requestedFilePath);
        return $vector;
    }
    method toString_0() {
        return JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($!jf_NAME).append_1($!jf_commonSeps.jf_COLON_SEP).append_1($!jf_abeHttpRequestInfoData.jf_HTTP_USER_AGENT).append_1($!jf_commonSeps.jf_COLON_SEP).append_1($!jf_httpUserAgent).append_1($!jf_commonSeps.jf_SPACE).append_1($!jf_abeHttpRequestInfoData.jf_REMOTE_ADDRESS).append_1($!jf_commonSeps.jf_COLON_SEP).append_1($!jf_remoteAddress).append_1($!jf_commonSeps.jf_SPACE).append_1($!jf_abeHttpRequestInfoData.jf_REMOTE_HOST).append_1($!jf_commonSeps.jf_COLON_SEP).append_1($!jf_remoteHost).append_1($!jf_commonSeps.jf_SPACE).append_1($!jf_abeHttpRequestInfoData.jf_REMOTE_HOST_BY_ADDRESS).append_1($!jf_commonSeps.jf_COLON_SEP).append_1($!jf_remoteHostByAddr).append_1($!jf_commonSeps.jf_SPACE).append_1($!jf_abeHttpRequestInfoData.jf_REMOTE_PORT).append_1($!jf_commonSeps.jf_COLON_SEP).append_1($!jf_remotePort).append_1($!jf_commonSeps.jf_SPACE).append_1($!jf_abeHttpRequestInfoData.jf_REQUEST_FILE_PATH).append_1($!jf_commonSeps.jf_COLON_SEP).append_1($!jf_requestedFilePath).toString_0();
    }
}


JR.register('org::allbinary::logic::communication::http::request::AbeHttpRequestInfo', org::allbinary::logic::communication::http::request::AbeHttpRequestInfo);

