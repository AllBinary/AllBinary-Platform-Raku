# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::logic::communication::http::request::RequestParams;
my $jci_MultipartRequestParams;

class org::allbinary::logic::communication::http::request::MultipartRequestParams is org::allbinary::logic::communication::http::request::RequestParams {
    has $.jf_logUtil is rw = Any;
    has $.jf_special is rw = False;

    submethod TWEAK() { $jci_MultipartRequestParams or org::allbinary::logic::communication::http::request::MultipartRequestParams.jclinit; }

    method jclinit() {
        return if $jci_MultipartRequestParams;
        $jci_MultipartRequestParams = True;
        org::allbinary::logic::communication::http::request::RequestParams.jclinit;
    }

    method initFields_MultipartRequestParams() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_special = False;
        self;
    }
    multi method jinit_MultipartRequestParams_1($request is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::http::HttpServletRequest')) }) {
        self.jinit_RequestParams_0();
        self.initFields_MultipartRequestParams();
        self.processMultipartRequest_1($request);
        self;
    }
    multi method jinit_MultipartRequestParams_1($pageContext is copy where { !.defined || JR.instanceOf($_, JR.c('javax::servlet::jsp::PageContext')) }) {
        self.jinit_RequestParams_0();
        self.initFields_MultipartRequestParams();
        self.processMultipartRequest_1($pageContext.getRequest_0());
        self;
    }
    method setSpecial_0() {
        $!jf_special = True;
    }
    method processMultipartRequest_1($request is copy) {
        {
            my $specialRequest = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $multipartRequestList = JR.c('org::allbinary::logic::communication::http::file::upload::AbFileUploadFactory').getInstance_0().getFileItemStreamList_1($request);
            if ((($multipartRequestList).defined)) {
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3((JR.s('FileItem List Size: ') ~ JR.str($multipartRequestList.size_0())), self, 'processMultipartRequest()');
                }
                my $fileItemArray = $multipartRequestList.toArray_0();
                my $size = $fileItemArray.elems;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    my $fileItem = $fileItemArray[$index];
                    my $name = $fileItem.getName_0();
                    if (JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($name)) {
                        $specialRequest.put_2($fileItem.getFieldName_0(), $fileItem.getString_0());
                    } else {
                        $specialRequest.put_2($fileItem.getFieldName_0(), $fileItem);
                    }
                }
                }
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    $!jf_logUtil.putF_3((JR.s('Special Request Data: ') ~ JR.s($specialRequest.toString_0())), self, 'processMultipartRequest()');
                }
                self.setSpecial_0();
                self.setMap_1($specialRequest);
            }
            CATCH { default {
                my $jcaughtN78769 = JR.caught($_);
                if (JR.instanceOf($jcaughtN78769, JR.c('org::apache::commons::fileupload::FileUploadBase_InvalidContentTypeException'))) {
                    my $e = $jcaughtN78769;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                $!jf_logUtil.putF_3('Using Normal RequestParams', self, 'processMultipartRequest()');
            }
            self.org::allbinary::logic::communication::http::request::RequestParams::setMap_1($request.getParameterMap_0());
                } elsif (JR.instanceOf($jcaughtN78769, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN78769;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUESTERROR)) {
                $!jf_logUtil.putF_3('Should Not Occur', self, 'processMultipartRequest()');
            }
            self.org::allbinary::logic::communication::http::request::RequestParams::setMap_1($request.getParameterMap_0());
                } else {
                    JR.throw($jcaughtN78769);
                }
            } }
        }
    }
    method toHashMap_0() {
        if ($!jf_special) {
            return self.getMap_0();
        } else {
            return self.org::allbinary::logic::communication::http::request::RequestParams::toHashMap_0();
        }
    }
}


JR.register('org::allbinary::logic::communication::http::request::MultipartRequestParams', org::allbinary::logic::communication::http::request::MultipartRequestParams);

