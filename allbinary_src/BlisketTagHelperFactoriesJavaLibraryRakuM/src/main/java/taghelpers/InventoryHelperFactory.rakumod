# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryHelperFactory;

class taghelpers::InventoryHelperFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;

    submethod TWEAK() { $jci_InventoryHelperFactory or taghelpers::InventoryHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_InventoryHelperFactory;
        $jci_InventoryHelperFactory = True;
    }

    method initFields_InventoryHelperFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_InventoryHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_InventoryHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        {
            return JR.c('taghelpers::InventoryHelper').new.jinit_InventoryHelper_2($hashMap, $pageContext);
            CATCH { default {
                my $jcaughtN69437 = JR.caught($_);
                if (JR.instanceOf($jcaughtN69437, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN69437;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_TAGHELPERFACTORYERROR)) {
                my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
                $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            }
            return Any;
                } else {
                    JR.throw($jcaughtN69437);
                }
            } }
        }
    }
}


JR.register('taghelpers::InventoryHelperFactory', taghelpers::InventoryHelperFactory);

