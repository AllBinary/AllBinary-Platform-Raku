# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_UpdateOrderHelperFactory;
my $jsf_UpdateOrderHelperFactory__CLASSNAME = 'admin.taghelpers.UpdateOrderHelper';
my $jsf_UpdateOrderHelperFactory__FACTORYNAME = 'UpdateOrderHelperFactory';

class admin::taghelpers::UpdateOrderHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_UpdateOrderHelperFactory or admin::taghelpers::UpdateOrderHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_UpdateOrderHelperFactory;
        $jci_UpdateOrderHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_UpdateOrderHelperFactory or admin::taghelpers::UpdateOrderHelperFactory.jclinit; $jsf_UpdateOrderHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_UpdateOrderHelperFactory or admin::taghelpers::UpdateOrderHelperFactory.jclinit; $jsf_UpdateOrderHelperFactory__FACTORYNAME }

    method initFields_UpdateOrderHelperFactory() {
        self;
    }
    method jinit_UpdateOrderHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_UpdateOrderHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_UpdateOrderHelperFactory__FACTORYNAME, $jsf_UpdateOrderHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::UpdateOrderHelperFactory', admin::taghelpers::UpdateOrderHelperFactory);

