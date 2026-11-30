# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.request
use v6.d;
need JR;
need java::lang::Object;
my $jci_AbResponseHandler;

class org::allbinary::logic::communication::http::request::AbResponseHandler is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_AbResponseHandler or org::allbinary::logic::communication::http::request::AbResponseHandler.jclinit; }

    method jclinit() {
        return if $jci_AbResponseHandler;
        $jci_AbResponseHandler = True;
    }

    method initFields_AbResponseHandler() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_AbResponseHandler_0() {
        self.jinit_Object_0();
        self.initFields_AbResponseHandler();
        self;
    }
    method sendJspTagRedirect_2($pageContext is copy, $e is copy) {
        $jci_AbResponseHandler or org::allbinary::logic::communication::http::request::AbResponseHandler.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $logUtil.put_4('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', $e);
            }
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendRedirect_2($pageContext, JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_ERRORPAGE);
            CATCH { default {
                my $jcaughtN68171 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68171, JR.c('java::lang::Exception'))) {
                    my $e2 = $jcaughtN68171;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LICENSINGERROR)) {
                $logUtil.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', $e);
            }
            JR.throw(JR.c('javax::servlet::jsp::JspTagException').new.jinit_JspTagException_0());
                } else {
                    JR.throw($jcaughtN68171);
                }
            } }
        }
    }
    method sendServletRedirect_2($pageContext is copy, $e is copy) {
        $jci_AbResponseHandler or org::allbinary::logic::communication::http::request::AbResponseHandler.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $logUtil.put_4('Jsp Tag Exception', 'AbResponseHandler', 'sendJspRedirect()', $e);
            }
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendRedirect_2($pageContext, JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_ERRORPAGE);
            CATCH { default {
                my $jcaughtN68635 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68635, JR.c('java::lang::Exception'))) {
                    my $e2 = $jcaughtN68635;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LICENSINGERROR)) {
                $logUtil.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspRedirect', $e);
            }
            JR.throw(JR.c('javax::servlet::ServletException').new.jinit_ServletException_0());
                } else {
                    JR.throw($jcaughtN68635);
                }
            } }
        }
    }
    method sendJspTagLicensingRedirect_2($pageContext is copy, $e is copy) {
        $jci_AbResponseHandler or org::allbinary::logic::communication::http::request::AbResponseHandler.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $logUtil.put_4('Licensing Exception', 'AbResponseHandler', 'sendJspTagLicensingRedirect()', $e);
            }
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendRedirect_2($pageContext, JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_LICENSEERRORPAGE);
            CATCH { default {
                my $jcaughtN69099 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69099, JR.c('java::lang::Exception'))) {
                    my $e2 = $jcaughtN69099;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LICENSINGERROR)) {
                $logUtil.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendJspTagLicensingRedirect', $e);
            }
            JR.throw(JR.c('javax::servlet::jsp::JspTagException').new.jinit_JspTagException_0());
                } else {
                    JR.throw($jcaughtN69099);
                }
            } }
        }
    }
    method sendServletLicensingRedirect_2($pageContext is copy, $e is copy) {
        $jci_AbResponseHandler or org::allbinary::logic::communication::http::request::AbResponseHandler.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $logUtil.put_4('Licensing Exception', 'AbResponseHandler', 'sendServletLicensingRedirect()', $e);
            }
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendRedirect_2($pageContext, JR.c('org::allbinary::globals::FREEBLISKET_PATH_GLOBALS').getInstance_0().jf_LICENSEERRORPAGE);
            CATCH { default {
                my $jcaughtN69563 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69563, JR.c('java::lang::Exception'))) {
                    my $e2 = $jcaughtN69563;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LICENSINGERROR)) {
                $logUtil.put_4('Exception in Redirect Handling', 'AbResponseHandler', 'sendServletLicensingRedirect', $e);
            }
            JR.throw(JR.c('javax::servlet::ServletException').new.jinit_ServletException_0());
                } else {
                    JR.throw($jcaughtN69563);
                }
            } }
        }
    }
    method sendRedirect_2($pageContext is copy, $page is copy) {
        $jci_AbResponseHandler or org::allbinary::logic::communication::http::request::AbResponseHandler.jclinit;
        my $request = $pageContext.getRequest_0();
        my $response = $pageContext.getResponse_0();
        my $requestDispatcher = $request.getRequestDispatcher_1($page);
        if ($response.isCommitted_0()) {
            $response.sendRedirect_1($page);
        } else {
            {
                $requestDispatcher.forward_2($request, $response);
                CATCH { default {
                    my $jcaughtN70186 = JR.caught($_);
                    if (JR.instanceOf($jcaughtN70186, JR.c('java::lang::Exception'))) {
                        my $e = $jcaughtN70186;
                $pageContext.getOut_0().print_1((JR.s('Error: ') ~ JR.s($page)));
                    } else {
                        JR.throw($jcaughtN70186);
                    }
                } }
            }
        }
    }
}


JR.register('org::allbinary::logic::communication::http::request::AbResponseHandler', org::allbinary::logic::communication::http::request::AbResponseHandler);

