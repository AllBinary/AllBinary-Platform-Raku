# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_QuoteHelperFactory;
my $jsf_QuoteHelperFactory__CLASSNAME = 'admin.taghelpers.QuoteHelper';
my $jsf_QuoteHelperFactory__FACTORYNAME = 'QuoteHelperFactory';

class admin::taghelpers::QuoteHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_QuoteHelperFactory or admin::taghelpers::QuoteHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_QuoteHelperFactory;
        $jci_QuoteHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_QuoteHelperFactory or admin::taghelpers::QuoteHelperFactory.jclinit; $jsf_QuoteHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_QuoteHelperFactory or admin::taghelpers::QuoteHelperFactory.jclinit; $jsf_QuoteHelperFactory__FACTORYNAME }

    method initFields_QuoteHelperFactory() {
        self;
    }
    method jinit_QuoteHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_QuoteHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_QuoteHelperFactory__FACTORYNAME, $jsf_QuoteHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::QuoteHelperFactory', admin::taghelpers::QuoteHelperFactory);

