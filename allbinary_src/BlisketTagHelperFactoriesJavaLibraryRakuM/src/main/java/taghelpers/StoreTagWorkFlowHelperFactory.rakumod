# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_StoreTagWorkFlowHelperFactory;

class taghelpers::StoreTagWorkFlowHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_StoreTagWorkFlowHelperFactory or taghelpers::StoreTagWorkFlowHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StoreTagWorkFlowHelperFactory;
        $jci_StoreTagWorkFlowHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_StoreTagWorkFlowHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_StoreTagWorkFlowHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_StoreTagWorkFlowHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('taghelpers::StoreTagWorkFlowHelper').new.jinit_StoreTagWorkFlowHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68631 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68631, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68631;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68631);
                }
            } }
        }
    }
}


JR.register('taghelpers::StoreTagWorkFlowHelperFactory', taghelpers::StoreTagWorkFlowHelperFactory);

