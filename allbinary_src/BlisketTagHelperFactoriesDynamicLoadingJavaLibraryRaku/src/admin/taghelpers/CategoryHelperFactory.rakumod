# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_CategoryHelperFactory;
my $jsf_CategoryHelperFactory__CLASSNAME = 'admin.taghelpers.CategoryHelper';
my $jsf_CategoryHelperFactory__FACTORYNAME = 'CategoryHelperFactory';

class admin::taghelpers::CategoryHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_CategoryHelperFactory or admin::taghelpers::CategoryHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_CategoryHelperFactory;
        $jci_CategoryHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_CategoryHelperFactory or admin::taghelpers::CategoryHelperFactory.jclinit; $jsf_CategoryHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_CategoryHelperFactory or admin::taghelpers::CategoryHelperFactory.jclinit; $jsf_CategoryHelperFactory__FACTORYNAME }

    method initFields_CategoryHelperFactory() {
        self;
    }
    method jinit_CategoryHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_CategoryHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_CategoryHelperFactory__FACTORYNAME, $jsf_CategoryHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::CategoryHelperFactory', admin::taghelpers::CategoryHelperFactory);

