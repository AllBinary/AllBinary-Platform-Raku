# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_BasicTextEmailHelperFactory;
my $jsf_BasicTextEmailHelperFactory__CLASSNAME = 'admin.taghelpers.BasicTextEmailHelper';
my $jsf_BasicTextEmailHelperFactory__FACTORYNAME = 'BasicTextEmailHelperFactory';

class admin::taghelpers::BasicTextEmailHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_BasicTextEmailHelperFactory or admin::taghelpers::BasicTextEmailHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicTextEmailHelperFactory;
        $jci_BasicTextEmailHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_BasicTextEmailHelperFactory or admin::taghelpers::BasicTextEmailHelperFactory.jclinit; $jsf_BasicTextEmailHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_BasicTextEmailHelperFactory or admin::taghelpers::BasicTextEmailHelperFactory.jclinit; $jsf_BasicTextEmailHelperFactory__FACTORYNAME }

    method initFields_BasicTextEmailHelperFactory() {
        self;
    }
    method jinit_BasicTextEmailHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_BasicTextEmailHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_BasicTextEmailHelperFactory__FACTORYNAME, $jsf_BasicTextEmailHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::BasicTextEmailHelperFactory', admin::taghelpers::BasicTextEmailHelperFactory);

