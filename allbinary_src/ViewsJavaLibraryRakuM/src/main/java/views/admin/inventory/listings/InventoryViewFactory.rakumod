# Generated Code Do Not Modify
# package views.admin.inventory.listings
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryViewFactory;

class views::admin::inventory::listings::InventoryViewFactory is java::lang::Object {

    submethod TWEAK() { $jci_InventoryViewFactory or views::admin::inventory::listings::InventoryViewFactory.jclinit; }

    method jclinit() {
        return if $jci_InventoryViewFactory;
        $jci_InventoryViewFactory = True;
    }

    method initFields_InventoryViewFactory() {
        self;
    }
    method jinit_InventoryViewFactory_0() {
        self.jinit_Object_0();
        self.initFields_InventoryViewFactory();
        self;
    }
    method getInstance_1($searchRequest is copy) {
        $jci_InventoryViewFactory or views::admin::inventory::listings::InventoryViewFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('views::generic::inventory::InventorySearch').new.jinit_InventorySearch_1($searchRequest);
            CATCH { default {
                my $jcaughtN69565 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69565, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69565;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'InventoryViewFactory', 'getInstance(SearchRequest)', $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69565);
                }
            } }
        }
    }
}


JR.register('views::admin::inventory::listings::InventoryViewFactory', views::admin::inventory::listings::InventoryViewFactory);

