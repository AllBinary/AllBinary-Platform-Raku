# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_AdminConfigurationHelperFactory;
my $jsf_AdminConfigurationHelperFactory__CLASSNAME = 'admin.taghelpers.AdminConfigurationHelper';
my $jsf_AdminConfigurationHelperFactory__FACTORYNAME = 'AdminConfigurationHelperFactory';

class admin::taghelpers::AdminConfigurationHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_AdminConfigurationHelperFactory or admin::taghelpers::AdminConfigurationHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationHelperFactory;
        $jci_AdminConfigurationHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AdminConfigurationHelperFactory or admin::taghelpers::AdminConfigurationHelperFactory.jclinit; $jsf_AdminConfigurationHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_AdminConfigurationHelperFactory or admin::taghelpers::AdminConfigurationHelperFactory.jclinit; $jsf_AdminConfigurationHelperFactory__FACTORYNAME }

    method initFields_AdminConfigurationHelperFactory() {
        self;
    }
    method jinit_AdminConfigurationHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdminConfigurationHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_AdminConfigurationHelperFactory__FACTORYNAME, $jsf_AdminConfigurationHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::AdminConfigurationHelperFactory', admin::taghelpers::AdminConfigurationHelperFactory);

