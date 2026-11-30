# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_CustomLoaderHelperFactory;
my $jsf_CustomLoaderHelperFactory__CLASSNAME = 'admin.taghelpers.CustomLoaderHelper';
my $jsf_CustomLoaderHelperFactory__FACTORYNAME = 'CustomLoaderHelperFactory';

class admin::taghelpers::CustomLoaderHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_CustomLoaderHelperFactory or admin::taghelpers::CustomLoaderHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_CustomLoaderHelperFactory;
        $jci_CustomLoaderHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_CustomLoaderHelperFactory or admin::taghelpers::CustomLoaderHelperFactory.jclinit; $jsf_CustomLoaderHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_CustomLoaderHelperFactory or admin::taghelpers::CustomLoaderHelperFactory.jclinit; $jsf_CustomLoaderHelperFactory__FACTORYNAME }

    method initFields_CustomLoaderHelperFactory() {
        self;
    }
    method jinit_CustomLoaderHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_CustomLoaderHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        my $abeClientInformation = JR.c('org::allbinary::logic::system::security::licensing::ServiceClientInformationInterfaceFactory').getInstance_0();
        return JR.c('admin::taghelpers::HelperFactory').getInstance_5($abeClientInformation, $jsf_CustomLoaderHelperFactory__FACTORYNAME, $jsf_CustomLoaderHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
    method getInstance_1($abeClientInformation is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_3($abeClientInformation, $jsf_CustomLoaderHelperFactory__FACTORYNAME, $jsf_CustomLoaderHelperFactory__CLASSNAME);
    }
}


JR.register('admin::taghelpers::CustomLoaderHelperFactory', admin::taghelpers::CustomLoaderHelperFactory);

