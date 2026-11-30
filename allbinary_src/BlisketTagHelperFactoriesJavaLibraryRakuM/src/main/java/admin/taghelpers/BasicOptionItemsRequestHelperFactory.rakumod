# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_BasicOptionItemsRequestHelperFactory;

class admin::taghelpers::BasicOptionItemsRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicOptionItemsRequestHelperFactory or admin::taghelpers::BasicOptionItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsRequestHelperFactory;
        $jci_BasicOptionItemsRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_BasicOptionItemsRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicOptionItemsRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_BasicOptionItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::BasicOptionItemsRequestHelper').new.jinit_BasicOptionItemsRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68746 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68746, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68746;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68746);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasicOptionItemsRequestHelperFactory', admin::taghelpers::BasicOptionItemsRequestHelperFactory);

