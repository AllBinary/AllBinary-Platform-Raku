# Generated Code Do Not Modify
# package servlet.request
use v6.d;
need JR;
need java::lang::Object;
need servlet::request::HttpServlet;
my $jci_RequestHandler;

class servlet::request::RequestHandler is servlet::request::HttpServlet {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_RequestHandler or servlet::request::RequestHandler.jclinit; }

    method jclinit() {
        return if $jci_RequestHandler;
        $jci_RequestHandler = True;
        servlet::request::HttpServlet.jclinit;
    }

    method initFields_RequestHandler() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }

    method jinit_RequestHandler_0() {
        self.jinit_HttpServlet_0();
        self.initFields_RequestHandler();
        self;
    }
    method init_1($config is copy) {
        self.servlet::request::HttpServlet::init_1($config);
    }
    method destroy_0() {
    }
    method processRequest_2($request is copy, $response is copy) {
        {
            $response.setContentType_1('text/html');
            my $out = $response.getWriter_0();
            my $workflowInterface = JR.c('org::allbinary::logic::control::workflow::RequestWorkFlowFactory').getInstance_4($request, $response, self.getServletConfig_0(), self.getServletContext_0());
            if ((($workflowInterface).defined)) {
                $out.print_1($workflowInterface.process_0());
            }
            $out.flush_0();
            $out.close_0();
            CATCH { default {
                my $jcaughtN68419 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68419, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN68419;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SERVLETERROR)) {
                $!jf_logUtil.put_4('Servlet LicensingException', self, 'processRequest()', $e);
            }
            $response.sendRedirect_1(self.jf_abcs.jf_globals.jf_URLGLOBALS.jf_LICENSEERRORPAGE);
                } elsif (JR.instanceOf($jcaughtN68419, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68419;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SERVLETERROR)) {
                $!jf_logUtil.put_4('Servlet Exception', self, 'processRequest()', $e);
            }
            $response.sendRedirect_1(self.jf_abcs.jf_globals.jf_URLGLOBALS.jf_ERRORPAGE);
                } else {
                    JR.throw($jcaughtN68419);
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
        return 'WorkFlow Request Handler';
    }
}


JR.register('servlet::request::RequestHandler', servlet::request::RequestHandler);

