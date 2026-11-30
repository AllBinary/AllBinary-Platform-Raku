# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_QuoteRequestHelperFactory;
my $jsf_QuoteRequestHelperFactory__CLASSNAME = 'admin.taghelpers.QuoteRequestHelper';
my $jsf_QuoteRequestHelperFactory__FACTORYNAME = 'QuodeRequestHelperFactory';

class admin::taghelpers::QuoteRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_QuoteRequestHelperFactory or admin::taghelpers::QuoteRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_QuoteRequestHelperFactory;
        $jci_QuoteRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_QuoteRequestHelperFactory or admin::taghelpers::QuoteRequestHelperFactory.jclinit; $jsf_QuoteRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_QuoteRequestHelperFactory or admin::taghelpers::QuoteRequestHelperFactory.jclinit; $jsf_QuoteRequestHelperFactory__FACTORYNAME }

    method initFields_QuoteRequestHelperFactory() {
        self;
    }
    method jinit_QuoteRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_QuoteRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_QuoteRequestHelperFactory__FACTORYNAME, $jsf_QuoteRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::QuoteRequestHelperFactory', admin::taghelpers::QuoteRequestHelperFactory);

