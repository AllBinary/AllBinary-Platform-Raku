# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need admin::tags::TableTag;
my $jci_PaymentGatewayTag;

class admin::tags::PaymentGatewayTag is admin::tags::TableTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentGatewayTag or admin::tags::PaymentGatewayTag.jclinit; }

    method jclinit() {
        return if $jci_PaymentGatewayTag;
        $jci_PaymentGatewayTag = True;
        admin::tags::TableTag.jclinit;
    }

    method initFields_PaymentGatewayTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentGatewayTag_0() {
        self.jinit_TableTag_0();
        self.initFields_PaymentGatewayTag();
        self.setTagHelperFactory_1(JR.c('admin::taghelpers::PaymentGatewayHelperFactory').new.jinit_PaymentGatewayHelperFactory_0());
        self.setTagRequestHelperFactory_1(JR.c('admin::taghelpers::PaymentGatewayHelperFactory').new.jinit_PaymentGatewayHelperFactory_0());
        self;
    }
    method process_0() {
        {
            my $anyType = JR.c('admin::taghelpers::PaymentGatewayHelperFactory').new.jinit_PaymentGatewayHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_PROCESS, Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70136 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70136, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70136;
            $!jf_logUtil.put_4('LicensingException', self, self.jf_commonStrings.jf_PROCESS, $e);
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70136, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70136;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70136);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if (self.isEnabled_0()) {
                if ((((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEORDEREVALBODYONERROR) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEORDERANDEVALBODY) == 0)) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                    my $output = self.process_0();
                    {;
                        self.jf_pageContext.getOut_0().print_1((JR.s($output) ~ JR.s('<br />')));
                    }
                    if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEORDEREVALBODYONERROR) == 0)) {
                        return self.jf_SKIP_BODY;
                    } else {
                        return self.jf_EVAL_BODY_INCLUDE;
                    }
                } else {
                    return self.admin::tags::TableTag::doStartTag_0();
                }
            }
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN70737 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70737, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70737;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN70737);
                }
            } }
        }
    }
}


JR.register('admin::tags::PaymentGatewayTag', admin::tags::PaymentGatewayTag);

