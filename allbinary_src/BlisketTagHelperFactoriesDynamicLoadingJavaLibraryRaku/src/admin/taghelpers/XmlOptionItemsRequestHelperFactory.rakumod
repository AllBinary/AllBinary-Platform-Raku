# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_XmlOptionItemsRequestHelperFactory;
my $jsf_XmlOptionItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.XmlOptionItemsRequestHelper';
my $jsf_XmlOptionItemsRequestHelperFactory__FACTORYNAME = 'XmlOptionHelperFactory';

class admin::taghelpers::XmlOptionItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_XmlOptionItemsRequestHelperFactory or admin::taghelpers::XmlOptionItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_XmlOptionItemsRequestHelperFactory;
        $jci_XmlOptionItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_XmlOptionItemsRequestHelperFactory or admin::taghelpers::XmlOptionItemsRequestHelperFactory.jclinit; $jsf_XmlOptionItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_XmlOptionItemsRequestHelperFactory or admin::taghelpers::XmlOptionItemsRequestHelperFactory.jclinit; $jsf_XmlOptionItemsRequestHelperFactory__FACTORYNAME }

    method initFields_XmlOptionItemsRequestHelperFactory() {
        self;
    }
    method jinit_XmlOptionItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_XmlOptionItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_XmlOptionItemsRequestHelperFactory__FACTORYNAME, $jsf_XmlOptionItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::XmlOptionItemsRequestHelperFactory', admin::taghelpers::XmlOptionItemsRequestHelperFactory);

