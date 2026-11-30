# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_LogHelperFactory;
my $jsf_LogHelperFactory__CLASSNAME = 'admin.taghelpers.LogHelper';
my $jsf_LogHelperFactory__FACTORYNAME = 'LogelperFactory';

class admin::taghelpers::LogHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_LogHelperFactory or admin::taghelpers::LogHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_LogHelperFactory;
        $jci_LogHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_LogHelperFactory or admin::taghelpers::LogHelperFactory.jclinit; $jsf_LogHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_LogHelperFactory or admin::taghelpers::LogHelperFactory.jclinit; $jsf_LogHelperFactory__FACTORYNAME }

    method initFields_LogHelperFactory() {
        self;
    }
    method jinit_LogHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_LogHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_LogHelperFactory__FACTORYNAME, $jsf_LogHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::LogHelperFactory', admin::taghelpers::LogHelperFactory);

