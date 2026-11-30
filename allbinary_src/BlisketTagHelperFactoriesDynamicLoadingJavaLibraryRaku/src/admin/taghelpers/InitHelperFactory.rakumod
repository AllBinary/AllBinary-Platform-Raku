# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_InitHelperFactory;
my $jsf_InitHelperFactory__CLASSNAME = 'admin.taghelpers.InitHelper';
my $jsf_InitHelperFactory__FACTORYNAME = 'InitHelperFactory';

class admin::taghelpers::InitHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_InitHelperFactory or admin::taghelpers::InitHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_InitHelperFactory;
        $jci_InitHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_InitHelperFactory or admin::taghelpers::InitHelperFactory.jclinit; $jsf_InitHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_InitHelperFactory or admin::taghelpers::InitHelperFactory.jclinit; $jsf_InitHelperFactory__FACTORYNAME }

    method initFields_InitHelperFactory() {
        self;
    }
    method jinit_InitHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_InitHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_InitHelperFactory__FACTORYNAME, $jsf_InitHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::InitHelperFactory', admin::taghelpers::InitHelperFactory);

