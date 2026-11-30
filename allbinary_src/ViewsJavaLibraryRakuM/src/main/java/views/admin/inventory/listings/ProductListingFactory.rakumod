# Generated Code Do Not Modify
# package views.admin.inventory.listings
use v6.d;
need JR;
need java::lang::Object;
my $jci_ProductListingFactory;

class views::admin::inventory::listings::ProductListingFactory is java::lang::Object {

    submethod TWEAK() { $jci_ProductListingFactory or views::admin::inventory::listings::ProductListingFactory.jclinit; }

    method jclinit() {
        return if $jci_ProductListingFactory;
        $jci_ProductListingFactory = True;
    }

    method initFields_ProductListingFactory() {
        self;
    }
    method jinit_ProductListingFactory_0() {
        self.jinit_Object_0();
        self.initFields_ProductListingFactory();
        self;
    }
    method getInstance_1($searchRequest is copy) {
        $jci_ProductListingFactory or views::admin::inventory::listings::ProductListingFactory.jclinit;
        my $logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        {
            return JR.c('views::admin::inventory::listings::ProductListing').new.jinit_ProductListing_1($searchRequest);
            CATCH { default {
                my $jcaughtN70450 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70450, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70450;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_FACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $logUtil.put_4($commonStrings.jf_EXCEPTION, 'ProductListingFactory', $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN70450);
                }
            } }
        }
    }
}


JR.register('views::admin::inventory::listings::ProductListingFactory', views::admin::inventory::listings::ProductListingFactory);

