# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_WorkFlowHelperFactory;

class admin::taghelpers::WorkFlowHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_WorkFlowHelperFactory or admin::taghelpers::WorkFlowHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_WorkFlowHelperFactory;
        $jci_WorkFlowHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_WorkFlowHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_WorkFlowHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_WorkFlowHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::WorkFlowHelper').new.jinit_WorkFlowHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68557 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68557, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68557;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68557);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::WorkFlowHelperFactory', admin::taghelpers::WorkFlowHelperFactory);

