# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_ValidatedViewHelperFactory;

class taghelpers::ValidatedViewHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_ValidatedViewHelperFactory or taghelpers::ValidatedViewHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_ValidatedViewHelperFactory;
        $jci_ValidatedViewHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_ValidatedViewHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_ValidatedViewHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_ValidatedViewHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('taghelpers::ValidationViewHelper').new.jinit_ValidationViewHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69082 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69082, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69082;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69082);
                }
            } }
        }
    }
}


JR.register('taghelpers::ValidatedViewHelperFactory', taghelpers::ValidatedViewHelperFactory);

