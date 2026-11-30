# Generated Code Do Not Modify
# package taghelpers.transform.info
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_TransformInfoHelperFactory;

class taghelpers::transform::info::TransformInfoHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoHelperFactory or taghelpers::transform::info::TransformInfoHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHelperFactory;
        $jci_TransformInfoHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_TransformInfoHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformInfoHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_TransformInfoHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('taghelpers::transform::info::TransformInfoHelper').new.jinit_TransformInfoHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68572 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68572, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68572;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68572);
                }
            } }
        }
    }
}


JR.register('taghelpers::transform::info::TransformInfoHelperFactory', taghelpers::transform::info::TransformInfoHelperFactory);

