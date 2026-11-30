# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_ValidatedViewHelperFactory;
my $jsf_ValidatedViewHelperFactory__CLASSNAME = 'taghelpers.ValidationViewHelper';
my $jsf_ValidatedViewHelperFactory__FACTORYNAME = 'taghelpers.ValidationViewHelperFactory';

class taghelpers::ValidatedViewHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_ValidatedViewHelperFactory or taghelpers::ValidatedViewHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_ValidatedViewHelperFactory;
        $jci_ValidatedViewHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_ValidatedViewHelperFactory or taghelpers::ValidatedViewHelperFactory.jclinit; $jsf_ValidatedViewHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_ValidatedViewHelperFactory or taghelpers::ValidatedViewHelperFactory.jclinit; $jsf_ValidatedViewHelperFactory__FACTORYNAME }

    method initFields_ValidatedViewHelperFactory() {
        self;
    }
    method jinit_ValidatedViewHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_ValidatedViewHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_ValidatedViewHelperFactory__FACTORYNAME, $jsf_ValidatedViewHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('taghelpers::ValidatedViewHelperFactory', taghelpers::ValidatedViewHelperFactory);

