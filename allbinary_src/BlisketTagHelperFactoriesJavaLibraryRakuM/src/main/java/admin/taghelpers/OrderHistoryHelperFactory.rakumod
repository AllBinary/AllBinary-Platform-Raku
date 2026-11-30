# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_OrderHistoryHelperFactory;

class admin::taghelpers::OrderHistoryHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_OrderHistoryHelperFactory or admin::taghelpers::OrderHistoryHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_OrderHistoryHelperFactory;
        $jci_OrderHistoryHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_OrderHistoryHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_OrderHistoryHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_OrderHistoryHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::OrderHistoryHelper').new.jinit_OrderHistoryHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69483 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69483, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69483;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69483);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::OrderHistoryHelperFactory', admin::taghelpers::OrderHistoryHelperFactory);

