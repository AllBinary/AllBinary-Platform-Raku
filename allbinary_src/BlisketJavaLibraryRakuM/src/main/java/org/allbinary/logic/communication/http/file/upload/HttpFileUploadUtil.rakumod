# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
use v6.d;
need JR;
need java::lang::Object;
my $jci_HttpFileUploadUtil;
my $jsf_HttpFileUploadUtil__instance = Any;

class org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_HttpFileUploadUtil or org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil.jclinit; }

    method jclinit() {
        return if $jci_HttpFileUploadUtil;
        $jci_HttpFileUploadUtil = True;
        $jsf_HttpFileUploadUtil__instance = JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').new.jinit_HttpFileUploadUtil_0();
    }
    method jsget_instance() is rw { $jci_HttpFileUploadUtil or org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil.jclinit; $jsf_HttpFileUploadUtil__instance }

    method initFields_HttpFileUploadUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method getInstance_0() {
        $jci_HttpFileUploadUtil or org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil.jclinit;
        return $jsf_HttpFileUploadUtil__instance;
    }
    method jinit_HttpFileUploadUtil_0() {
        self.jinit_Object_0();
        self.initFields_HttpFileUploadUtil();
        self;
    }
    method isValid_1($anyType is copy) {
        if (((($anyType).defined) && (!(JR.instanceOf($anyType, Str))))) {
            if (JR.instanceOf($anyType, JR.c('org::apache::commons::fileupload::FileItem'))) {
                return True;
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1((JR.s('Object Not Instance Of FileItem but is: ') ~ JR.s(JR.c('org::allbinary::logic::java::anyType::clazz::ClassUtil').viewAll_2($anyType, JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_NEW_LINE)))));
            }
        }
        return False;
    }
    multi method log_1($fileItem is copy where { !.defined || JR.instanceOf($_, JR.c('org::apache::commons::fileupload::FileItemStream')) }) {
        $jci_HttpFileUploadUtil or org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $stringBuffer.append_1('FileItem Log:');
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Content Type:');
        $stringBuffer.append_1($fileItem.getContentType_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Field Name:');
        $stringBuffer.append_1($fileItem.getFieldName_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Name:');
        $stringBuffer.append_1($fileItem.getName_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Size:');
        $stringBuffer.append_1(' Not Calculated Yet');
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTP)) {
            $logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'log()');
        }
    }
    multi method log_1($fileItem is copy where { !.defined || JR.instanceOf($_, JR.c('org::apache::commons::fileupload::FileItem')) }) {
        $jci_HttpFileUploadUtil or org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $stringBuffer.append_1('FileItem Log:');
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Content Type:');
        $stringBuffer.append_1($fileItem.getContentType_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Field Name:');
        $stringBuffer.append_1($fileItem.getFieldName_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Name:');
        $stringBuffer.append_1($fileItem.getName_0());
        $stringBuffer.append_1($commonSeps.jf_NEW_LINE);
        $stringBuffer.append_1('Size:');
        $stringBuffer.appendlong_1(JR.d2l($fileItem.getSize_0()));
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
            $logUtil.putF_3($stringBuffer.toString_0(), self.getInstance_0(), 'log()');
        }
    }
}


JR.register('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil', org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil);

