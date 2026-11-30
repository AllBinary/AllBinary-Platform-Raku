# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_OrderTag;

class admin::tags::OrderTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_command is rw = Any;
    has $.jf_storeName is rw = Any;
    has $.jf_propertiesHashMap is rw = Any;

    submethod TWEAK() { $jci_OrderTag or admin::tags::OrderTag.jclinit; }

    method jclinit() {
        return if $jci_OrderTag;
        $jci_OrderTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_OrderTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_OrderTag();
        self;
    }
    method setCommand_1($command is copy) {
        $!jf_command = $command;
    }
    method setStoreName_1($value is copy) {
        $!jf_storeName = $value;
    }
    method process_0() {
        {
            my $anyType = JR.c('admin::taghelpers::OrderHelperFactory').new.jinit_OrderHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $helperClass = JR.getClass($anyType);
            my $method = $helperClass.getMethod_2(self.jf_commonStrings.jf_PROCESS, Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN71517 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71517, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN71517;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN71517, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71517;
            my $error = 'Failed to Process Order: ';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_PROCESS, $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN71517);
                }
            } }
        }
    }
    method setPaymentGateway_0() {
        {
            my $anyType = JR.c('admin::taghelpers::OrderHelperFactory').new.jinit_OrderHelperFactory_0().getInstance_2($!jf_propertiesHashMap, self.jf_pageContext);
            my $addressHelperClass = JR.getClass($anyType);
            my $method = $addressHelperClass.getMethod_2('setPaymentGateway', Any);
            my $result = $method.invoke_2($anyType, Any);
            return $result;
            CATCH { default {
                my $jcaughtN72081 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72081, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72081;
            JR.throw($e);
                } elsif (JR.instanceOf($jcaughtN72081, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72081;
            my $error = 'Failed to setPaymentGateway for Order';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'setPaymentGateway()', $e);
            }
            return False;
                } else {
                    JR.throw($jcaughtN72081);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            if ((($!jf_command).defined)) {
                $!jf_propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
                $!jf_propertiesHashMap.put_2(JR.c('org::allbinary::business::context::modules::storefront::StoreFrontData').getInstance_0().jf_NAME, $!jf_storeName);
                if (($!jf_command.compareTo_1(JR.c('org::allbinary::globals::GLOBALS2').jsget_PROCESS) == 0)) {
                    self.process_0();
                } elsif (($!jf_command.compareTo_1(JR.c('org::allbinary::business::user::commerce::money::payment::gateway::PaymentGatewayData').jsget_NAME.toString_0()) == 0)) {
                    if ((JR.same(self.setPaymentGateway_0(), True))) {
                        return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_EVAL_BODY_INCLUDE;
                    }
                }
            }
            return JR.c('javax::servlet::jsp::tagext::TagSupport').jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN72626 = JR.caught($_);
                if (JR.instanceOf($jcaughtN72626, JR.c('org::allbinary::logic::system::security::licensing::LicensingException'))) {
                    my $e = $jcaughtN72626;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagLicensingRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } elsif (JR.instanceOf($jcaughtN72626, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN72626;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN72626);
                }
            } }
        }
    }
}


JR.register('admin::tags::OrderTag', admin::tags::OrderTag);

