# Generated Code Do Not Modify
# package taghelpers.transform.info
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_TransformInfoRequestHelperFactory;

class taghelpers::transform::info::TransformInfoRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_TransformInfoRequestHelperFactory or taghelpers::transform::info::TransformInfoRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoRequestHelperFactory;
        $jci_TransformInfoRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_TransformInfoRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_TransformInfoRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_TransformInfoRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('taghelpers::transform::info::TransformInfoRequestHelper').new.jinit_TransformInfoRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68754 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68754, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68754;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68754);
                }
            } }
        }
    }
}


JR.register('taghelpers::transform::info::TransformInfoRequestHelperFactory', taghelpers::transform::info::TransformInfoRequestHelperFactory);

