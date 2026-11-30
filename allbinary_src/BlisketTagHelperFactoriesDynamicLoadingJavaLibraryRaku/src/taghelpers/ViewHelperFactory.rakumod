# Generated Code Do Not Modify
# package taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_ViewHelperFactory;
my $jsf_ViewHelperFactory__CLASSNAME = 'taghelpers.ViewHelper';
my $jsf_ViewHelperFactory__FACTORYNAME = 'taghelpers.ViewHelperFactory';

class taghelpers::ViewHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_ViewHelperFactory or taghelpers::ViewHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_ViewHelperFactory;
        $jci_ViewHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_ViewHelperFactory or taghelpers::ViewHelperFactory.jclinit; $jsf_ViewHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_ViewHelperFactory or taghelpers::ViewHelperFactory.jclinit; $jsf_ViewHelperFactory__FACTORYNAME }

    method initFields_ViewHelperFactory() {
        self;
    }
    method jinit_ViewHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_ViewHelperFactory();
        self;
    }
    method getInstance_2($propertiesHashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_ViewHelperFactory__FACTORYNAME, $jsf_ViewHelperFactory__CLASSNAME, $propertiesHashMap, $pageContext);
    }
}


JR.register('taghelpers::ViewHelperFactory', taghelpers::ViewHelperFactory);

