# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactory;
my $jci_InventoryRequestHelperFactory;

class admin::taghelpers::InventoryRequestHelperFactory is admin::taghelpers::TagHelperFactory {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InventoryRequestHelperFactory or admin::taghelpers::InventoryRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_InventoryRequestHelperFactory;
        $jci_InventoryRequestHelperFactory = True;
        admin::taghelpers::TagHelperFactory.jclinit;
    }

    method initFields_InventoryRequestHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InventoryRequestHelperFactory_0() {
        self.jinit_TagHelperFactory_0();
        self.initFields_InventoryRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('admin::taghelpers::InventoryRequestHelper').new.jinit_InventoryRequestHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69088 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69088, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69088;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, self.jf_commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69088);
                }
            } }
        }
    }
}


JR.register('admin::taghelpers::InventoryRequestHelperFactory', admin::taghelpers::InventoryRequestHelperFactory);

