# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_BasicGroupItemsRequestHelperFactory;

class admin::taghelpers::BasicGroupItemsRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_BasicGroupItemsRequestHelperFactory or admin::taghelpers::BasicGroupItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGroupItemsRequestHelperFactory;
        $jci_BasicGroupItemsRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_BasicGroupItemsRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicGroupItemsRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_BasicGroupItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::BasicGroupItemsRequestHelper').new.jinit_BasicGroupItemsRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN68771 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68771, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68771;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN68771);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::BasicGroupItemsRequestHelperFactory', admin::taghelpers::BasicGroupItemsRequestHelperFactory);

