# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::StoreValidationTransformTag;
my $jci_PaymentProcessTag;

class admin::tags::PaymentProcessTag is tags::StoreValidationTransformTag {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_PaymentProcessTag or admin::tags::PaymentProcessTag.jclinit; }

    method jclinit() {
        return if $jci_PaymentProcessTag;
        $jci_PaymentProcessTag = True;
        tags::StoreValidationTransformTag.jclinit;
    }

    method initFields_PaymentProcessTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_PaymentProcessTag_0() {
        self.jinit_StoreValidationTransformTag_0();
        self.initFields_PaymentProcessTag();
        self;
    }
    method process_0() {
        {
            my $anyType = JR.c('admin::taghelpers::PaymentProcessHelperFactory').new.jinit_PaymentProcessHelperFactory_0().getInstance_2(self.getPropertiesHashMap_0(), self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_PROCESS, Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN70172 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70172, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN70172;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_LICENSINGERROR)) {
                $!jf_logUtil.put_4('LicensingException', self, self.jf_commonStrings.jf_PROCESS, $e);
            }
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN70172, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70172;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_JSPTAGERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70172);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if ((((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEORDEREVALBODYONERROR) == 0) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEORDERANDEVALBODY) == 0)) || (self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEFORMEVALBODYONERROR) == 0))) {
                self.jf_pageContext.getOut_0().print_1((JR.str(self.process_0()) ~ JR.s('<br />')));
                if ((self.getCommand_0().compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_AUTHORIZEORDEREVALBODYONERROR) == 0)) {
                    return self.jf_SKIP_BODY;
                } else {
                    return self.jf_EVAL_BODY_INCLUDE;
                }
            } else {
                JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No Such Payment Processing Command'));
            }
            CATCH { default {
                my $jcaughtN70835 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70835, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70835;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN70835);
                }
            } }
        }
    }
}


JR.register('admin::tags::PaymentProcessTag', admin::tags::PaymentProcessTag);

