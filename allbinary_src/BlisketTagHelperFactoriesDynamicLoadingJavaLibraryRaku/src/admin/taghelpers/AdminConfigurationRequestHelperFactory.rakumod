# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_AdminConfigurationRequestHelperFactory;
my $jsf_AdminConfigurationRequestHelperFactory__CLASSNAME = 'admin.taghelpers.AdminConfigurationRequestHelper';
my $jsf_AdminConfigurationRequestHelperFactory__FACTORYNAME = 'AdminConfigurationRequestHelperFactory';

class admin::taghelpers::AdminConfigurationRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_AdminConfigurationRequestHelperFactory or admin::taghelpers::AdminConfigurationRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_AdminConfigurationRequestHelperFactory;
        $jci_AdminConfigurationRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_AdminConfigurationRequestHelperFactory or admin::taghelpers::AdminConfigurationRequestHelperFactory.jclinit; $jsf_AdminConfigurationRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_AdminConfigurationRequestHelperFactory or admin::taghelpers::AdminConfigurationRequestHelperFactory.jclinit; $jsf_AdminConfigurationRequestHelperFactory__FACTORYNAME }

    method initFields_AdminConfigurationRequestHelperFactory() {
        self;
    }
    method jinit_AdminConfigurationRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_AdminConfigurationRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_AdminConfigurationRequestHelperFactory__FACTORYNAME, $jsf_AdminConfigurationRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::AdminConfigurationRequestHelperFactory', admin::taghelpers::AdminConfigurationRequestHelperFactory);

