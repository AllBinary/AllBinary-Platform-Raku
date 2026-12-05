# Generated Code Do Not Modify
# package org.allbinary.servlet
use v6.d;
need JR;
need java::lang::Object;
need javax::servlet::http::HttpServlet;
my $jci_MagicalImageServlet;

class org::allbinary::servlet::MagicalImageServlet is javax::servlet::http::HttpServlet {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;

    submethod TWEAK() { $jci_MagicalImageServlet or org::allbinary::servlet::MagicalImageServlet.jclinit; }

    method jclinit() {
        return if $jci_MagicalImageServlet;
        $jci_MagicalImageServlet = True;
        javax::servlet::http::HttpServlet.jclinit;
    }

    method initFields_MagicalImageServlet() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }

    method jinit_MagicalImageServlet_0() {
        self.jinit_HttpServlet_0();
        self.initFields_MagicalImageServlet();
        self;
    }
    method processRequest_2($request is copy, $response is copy) {
        my $inputStream = Any;
        {
            LEAVE {
            JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($response.getOutputStream_0());
            if ((!JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().close_1($inputStream))) {
                $response.sendError_1(JR.c('javax::servlet::http::HttpServletResponse').jsget_SC_NOT_FOUND);
            }; Nil; }
            JR.c('org::allbinary::servlet::BlisketServletUtil').getInstance_0().init_1($request);
            my $requestURI = $request.getRequestURI_0();
            my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1((JR.s(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0()) ~ JR.s($requestURI)));
            $inputStream = JR.c('org::allbinary::logic::io::CloudStreamUtil').getInstance_0().getFileAnyWhere_1($file);
            my $outputStream = JR.c('java::io::ByteArrayOutputStream').new.jinit_ByteArrayOutputStream_1(8000);
            my $byteArray = JR.c('org::allbinary::logic::io::StreamUtil').getInstance_0().getByteArray_3($inputStream, $outputStream, JR.newArray(16384, 0));
            $response.setContentType_1('image/jpeg;charset=utf-8');
            $response.getOutputStream_0().write_1($byteArray);
            CATCH { default {
                my $jcaughtN71279 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71279, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71279;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4($!jf_commonStrings.jf_EXCEPTION, self, 'processRequest()', $e);
            }
                } else {
                    JR.throw($jcaughtN71279);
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
        return 'Serves Up Image From Local or Cloud';
    }
}


JR.register('org::allbinary::servlet::MagicalImageServlet', org::allbinary::servlet::MagicalImageServlet);

