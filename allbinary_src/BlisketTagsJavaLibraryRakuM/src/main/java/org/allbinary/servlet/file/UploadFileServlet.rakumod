# Generated Code Do Not Modify
# package org.allbinary.servlet.file
use v6.d;
need JR;
need java::lang::Object;
need javax::servlet::http::HttpServlet;
my $jci_UploadFileServlet;

class org::allbinary::servlet::file::UploadFileServlet is javax::servlet::http::HttpServlet {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_requestHashMap is rw = Any;
    has $.jf_fileName is rw = Any;

    submethod TWEAK() { $jci_UploadFileServlet or org::allbinary::servlet::file::UploadFileServlet.jclinit; }

    method jclinit() {
        return if $jci_UploadFileServlet;
        $jci_UploadFileServlet = True;
        javax::servlet::http::HttpServlet.jclinit;
    }

    method initFields_UploadFileServlet() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_UploadFileServlet_0() {
        self.jinit_HttpServlet_0();
        self.initFields_UploadFileServlet();
        self;
    }
    method processRequest_2($request is copy, $response is copy) {
        my $isError = False;
        my $inputStream = Any;
        {
            LEAVE {
            if ((!$isError)) {
                JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($response.getOutputStream_0());
            }
            if ((!JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($inputStream))) {
            }; Nil; }
            JR.c('org::allbinary::servlet::BlisketServletUtil').getInstance_0().init_1($request);
            $!jf_requestHashMap = JR.c('org::allbinary::logic::communication::http::request::MultipartRequestParams').new.jinit_MultipartRequestParams_1($request).toHashMap_0();
            my $filePath = $!jf_requestHashMap.get_1(JR.c('org::allbinary::logic::communication::http::file::upload::FileUploadData').getInstance_0().jf_UPLOAD_TO_FILE_PATH);
            if ((!($filePath).defined)) {
                $isError = True;
                $response.sendError_1(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_NOT_FOUND);
                return;
            }
            my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $authenticationHelper = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($hashMap, $request);
            if ($authenticationHelper.isAuthenticated_0()) {
                if (JR.c('admin::taghelpers::AuthenticationHelperUtil').getInstance_0().isAuthorized_2($authenticationHelper, $filePath)) {
                    self.saveFile_1($filePath);
                    $response.setContentType_1('text/plain');
                    $response.getOutputStream_0().write_1('OK!'.getBytes_0());
                } else {
                    $isError = True;
                    $response.sendError_2(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_UNAUTHORIZED, 'You are not Authorized');
                }
            } else {
                $isError = True;
                $response.sendError_2(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_UNAUTHORIZED, 'Please Login');
            }
            CATCH { default {
                my $jcaughtN73397 = JR.caught($_);
                if (JR.instanceOf($jcaughtN73397, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN73397;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'processRequest()', $e);
            }
            $isError = True;
            $response.sendError_1(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_NOT_FOUND);
                } else {
                    JR.throw($jcaughtN73397);
                }
            } }
        }
    }
    method saveFile_1($filePath is copy) {
        my $fileOutputStream = Any;
        {
            LEAVE {
            if ((($fileOutputStream).defined)) {
                $fileOutputStream.close_0();
            }; Nil; }
            my $fileItem = $!jf_requestHashMap.get_1(JR.c('org::allbinary::logic::communication::http::file::upload::FileUploadData').getInstance_0().jf_FILE_DATA);
            if (((($fileItem).defined) && ($fileItem.getSize_0() > 1))) {
                $!jf_fileName = JR.c('org::allbinary::logic::communication::http::request::HttpRequestUtil').getInstance_0().generateFileName_1($fileItem.getName_0());
                if (($filePath.endsWith_1('/') || $filePath.endsWith_1("\\"))) {
                    $filePath = (JR.s($filePath) ~ JR.s($!jf_fileName));
                }
                my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($filePath)));
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_HTTPREQUEST)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('Uploaded File: ');
                    $stringBuffer.append_1($!jf_fileName);
                    $stringBuffer.append_1(' New File: ');
                    $stringBuffer.append_1($file.getPath_0());
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'saveFile()');
                }
                JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').log_1($fileItem);
                my $byteArray = $fileItem.get_0();
                if ($file.isFile_0()) {
                    $file.delete_0();
                    $file.createNewFile_0();
                }
                $fileOutputStream = JR.c('org::allbinary::logic::io::AbFileOutputStream').createFromAbFile_1($file);
                $fileOutputStream.write_1($byteArray);
            }
        }
    }
    method doGet_2($request is copy, $response is copy) {
        self.processRequest_2($request, $response);
    }
    method doPost_2($request is copy, $response is copy) {
        self.processRequest_2($request, $response);
    }
    method getServletInfo_0() {
        return 'Upload Cloud Files';
    }
}


JR.register('org::allbinary::servlet::file::UploadFileServlet', org::allbinary::servlet::file::UploadFileServlet);

