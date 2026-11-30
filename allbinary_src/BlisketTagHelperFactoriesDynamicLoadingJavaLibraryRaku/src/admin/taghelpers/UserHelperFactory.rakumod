# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_UserHelperFactory;
my $jsf_UserHelperFactory__CLASSNAME = 'admin.taghelpers.UserHelper';
my $jsf_UserHelperFactory__FACTORYNAME = 'UserHelperFactory';

class admin::taghelpers::UserHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_UserHelperFactory or admin::taghelpers::UserHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_UserHelperFactory;
        $jci_UserHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_UserHelperFactory or admin::taghelpers::UserHelperFactory.jclinit; $jsf_UserHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_UserHelperFactory or admin::taghelpers::UserHelperFactory.jclinit; $jsf_UserHelperFactory__FACTORYNAME }

    method initFields_UserHelperFactory() {
        self;
    }
    method jinit_UserHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_UserHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_UserHelperFactory__FACTORYNAME, $jsf_UserHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::UserHelperFactory', admin::taghelpers::UserHelperFactory);

