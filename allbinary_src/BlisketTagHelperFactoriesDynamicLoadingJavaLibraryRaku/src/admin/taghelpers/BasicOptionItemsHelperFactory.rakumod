# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BasicOptionItemsHelperFactory;
my $jsf_BasicOptionItemsHelperFactory__CLASSNAME = 'admin.taghelpers.BasicOptionItemsHelper';
my $jsf_BasicOptionItemsHelperFactory__FACTORYNAME = 'BasicOptionItemsHelperFactory';

class admin::taghelpers::BasicOptionItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BasicOptionItemsHelperFactory or admin::taghelpers::BasicOptionItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicOptionItemsHelperFactory;
        $jci_BasicOptionItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BasicOptionItemsHelperFactory or admin::taghelpers::BasicOptionItemsHelperFactory.jclinit; $jsf_BasicOptionItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BasicOptionItemsHelperFactory or admin::taghelpers::BasicOptionItemsHelperFactory.jclinit; $jsf_BasicOptionItemsHelperFactory__FACTORYNAME }

    method initFields_BasicOptionItemsHelperFactory() {
        self;
    }
    method jinit_BasicOptionItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicOptionItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BasicOptionItemsHelperFactory__FACTORYNAME, $jsf_BasicOptionItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BasicOptionItemsHelperFactory', admin::taghelpers::BasicOptionItemsHelperFactory);

