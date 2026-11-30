# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_CategoryRequestHelperFactory;
my $jsf_CategoryRequestHelperFactory__CLASSNAME = 'admin.taghelpers.CategoryRequestHelper';
my $jsf_CategoryRequestHelperFactory__FACTORYNAME = 'CategoryRequestHelperFactory';

class admin::taghelpers::CategoryRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_CategoryRequestHelperFactory or admin::taghelpers::CategoryRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_CategoryRequestHelperFactory;
        $jci_CategoryRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_CategoryRequestHelperFactory or admin::taghelpers::CategoryRequestHelperFactory.jclinit; $jsf_CategoryRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_CategoryRequestHelperFactory or admin::taghelpers::CategoryRequestHelperFactory.jclinit; $jsf_CategoryRequestHelperFactory__FACTORYNAME }

    method initFields_CategoryRequestHelperFactory() {
        self;
    }
    method jinit_CategoryRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_CategoryRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_CategoryRequestHelperFactory__FACTORYNAME, $jsf_CategoryRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::CategoryRequestHelperFactory', admin::taghelpers::CategoryRequestHelperFactory);

