# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_XmlOptionItemsHelperFactory;
my $jsf_XmlOptionItemsHelperFactory__CLASSNAME = 'admin.taghelpers.XmlOptionItemsHelper';
my $jsf_XmlOptionItemsHelperFactory__FACTORYNAME = 'XmlOptionHelperFactory';

class admin::taghelpers::XmlOptionItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_XmlOptionItemsHelperFactory or admin::taghelpers::XmlOptionItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_XmlOptionItemsHelperFactory;
        $jci_XmlOptionItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_XmlOptionItemsHelperFactory or admin::taghelpers::XmlOptionItemsHelperFactory.jclinit; $jsf_XmlOptionItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_XmlOptionItemsHelperFactory or admin::taghelpers::XmlOptionItemsHelperFactory.jclinit; $jsf_XmlOptionItemsHelperFactory__FACTORYNAME }

    method initFields_XmlOptionItemsHelperFactory() {
        self;
    }
    method jinit_XmlOptionItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_XmlOptionItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_XmlOptionItemsHelperFactory__FACTORYNAME, $jsf_XmlOptionItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::XmlOptionItemsHelperFactory', admin::taghelpers::XmlOptionItemsHelperFactory);

