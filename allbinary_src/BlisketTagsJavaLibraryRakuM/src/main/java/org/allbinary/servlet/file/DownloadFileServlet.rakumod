# Generated Code Do Not Modify
# package org.allbinary.servlet.file
use v6.d;
need JR;
need java::lang::Object;
need javax::servlet::http::HttpServlet;
my $jci_DownloadFileServlet;

class org::allbinary::servlet::file::DownloadFileServlet is javax::servlet::http::HttpServlet {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_DOWNLOAD is rw = Any;
    has $.jf_DEFAULT_BUFFER_SIZE is rw = 0;

    submethod TWEAK() { $jci_DownloadFileServlet or org::allbinary::servlet::file::DownloadFileServlet.jclinit; }

    method jclinit() {
        return if $jci_DownloadFileServlet;
        $jci_DownloadFileServlet = True;
        javax::servlet::http::HttpServlet.jclinit;
    }

    method initFields_DownloadFileServlet() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        $!jf_DOWNLOAD = 'download';
        $!jf_DEFAULT_BUFFER_SIZE = 16384;
        self;
    }

    method jinit_DownloadFileServlet_0() {
        self.jinit_HttpServlet_0();
        self.initFields_DownloadFileServlet();
        self;
    }
    method processRequest_2($request is copy, $response is copy) {
        my $inputStream = Any;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($response.getOutputStream_0());
            if ((!JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($inputStream))) {
            }; Nil; }
            JR.c('org::allbinary::servlet::BlisketServletUtil').getInstance_0().init_1($request);
            my $requestPath = $request.getRequestURI_0();
            if ((!($requestPath).defined)) {
                $response.sendError_1(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_NOT_FOUND);
                return;
            }
            my $beginIndex = $requestPath.indexOf_1($!jf_DOWNLOAD);
            my $filePath = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().jf_EMPTY_STRING;
            if (($beginIndex >= 0)) {
                $filePath = $requestPath.substring_1(JR.i32($beginIndex + $!jf_DOWNLOAD.length_0()));
            } else {
                $response.sendError_1(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_NOT_FOUND);
            }
            my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($filePath)));
            if ((!$file.exists_0())) {
                $response.sendError_1(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_NOT_FOUND);
                return;
            }
            my $hashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            my $authenticationHelper = JR.c('admin::taghelpers::AuthenticationHelperFactory').new.jinit_AuthenticationHelperFactory_0().getInstance_2($hashMap, $request);
            if ($authenticationHelper.isAuthenticated_0()) {
                if (JR.c('admin::taghelpers::AuthenticationHelperUtil').getInstance_0().isAuthorized_2($authenticationHelper, $filePath)) {
                    $inputStream = JR.c('org::allbinary::logic::io::CloudStreamUtil').getInstance_0().getFile_1($file);
                    my $contentType = self.getServletContext_0().getMimeType_1($file.getName_0());
                    if ((!($contentType).defined)) {
                        $contentType = 'application/octet-stream';
                    }
                    $response.reset_0();
                    $response.setBufferSize_1($!jf_DEFAULT_BUFFER_SIZE);
                    $response.setContentType_1($contentType);
                    $response.setHeader_2('Content-Length', JR.c('java::lang::String').valueOf_1($file.length_0()));
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1("attachment; filename=\"");
                    $stringBuffer.append_1($file.getName_0());
                    $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_QUOTE);
                    $response.setHeader_2('Content-Disposition', $stringBuffer.toString_0());
                    JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().get_3($inputStream, $response.getOutputStream_0(), JR.newArray(16348, 0));
                } else {
                    $response.sendError_2(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_UNAUTHORIZED, 'You are not Authorized');
                }
            } else {
                $response.sendError_2(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_UNAUTHORIZED, 'Please Login');
            }
            CATCH { default {
                my $jcaughtN72801 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72801, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72801;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'processRequest()', $e);
            }
            $response.sendError_1(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_NOT_FOUND);
                } else {
                    JR.throw($jcaughtN72801);
                }
            } }
        }
    }
    method doGet_2($request is copy, $response is copy) {
        self.processRequest_2($request, $response);
    }
    method doPost_2($request is copy, $response is copy) {
        self.processRequest_2($request, $response);
    }
    method getServletInfo_0() {
        return 'Serves Up Cloud Files';
    }
}


JR.register('org::allbinary::servlet::file::DownloadFileServlet', org::allbinary::servlet::file::DownloadFileServlet);

