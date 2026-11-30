# Generated Code Do Not Modify
# package admin.tags
use v6.d;
need JR;
need java::lang::Object;
need tags::CustomTagSupport;
my $jci_BasicTextEmailTag;

class admin::tags::BasicTextEmailTag is tags::CustomTagSupport {
    has $.jf_logUtil is rw = Any;
    has $.jf_subject is rw = Any;
    has $.jf_body is rw = Any;

    submethod TWEAK() { $jci_BasicTextEmailTag or admin::tags::BasicTextEmailTag.jclinit; }

    method jclinit() {
        return if $jci_BasicTextEmailTag;
        $jci_BasicTextEmailTag = True;
        tags::CustomTagSupport.jclinit;
    }

    method initFields_BasicTextEmailTag() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicTextEmailTag_0() {
        self.jinit_CustomTagSupport_0();
        self.initFields_BasicTextEmailTag();
        self;
    }
    method setSubject_1($value is copy) {
        $!jf_subject = $value;
    }
    method setBody_1($value is copy) {
        $!jf_body = $value;
    }
    method send_0() {
        {
            my $propertiesHashMap = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
            $propertiesHashMap.put_2('Subject', $!jf_subject);
            $propertiesHashMap.put_2('Body', $!jf_body);
            my $anyType = JR.c('admin::taghelpers::BasicTextEmailHelperFactory').new.jinit_BasicTextEmailHelperFactory_0().getInstance_2($propertiesHashMap, self.jf_pageContext);
            my $method = JR.getClass($anyType).getMethod_2('send', Any);
            $method.invoke_2($anyType, Any);
            return 'Email Sent';
            CATCH { default {
                my $jcaughtN70225 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70225, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70225;
            my $error = 'Failed to Send Email.';
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_SQLTAGSERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'send()', $e);
            }
            return $error;
                } else {
                    JR.throw($jcaughtN70225);
                }
            } }
        }
    }
    method doStartTag_0() {
        {
            self.jf_pageContext.getOut_0().print_1(self.send_0());
            return self.jsget_SKIP_BODY;
            CATCH { default {
                my $jcaughtN70761 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70761, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70761;
            JR.c('org::allbinary::logic::communication::http::request::AbResponseHandler').sendJspTagRedirect_2(self.jf_pageContext, $e);
            return self.jsget_SKIP_BODY;
                } else {
                    JR.throw($jcaughtN70761);
                }
            } }
        }
    }
}


JR.register('admin::tags::BasicTextEmailTag', admin::tags::BasicTextEmailTag);

