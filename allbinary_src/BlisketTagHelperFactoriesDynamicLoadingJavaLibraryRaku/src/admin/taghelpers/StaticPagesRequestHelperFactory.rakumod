# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_StaticPagesRequestHelperFactory;
my $jsf_StaticPagesRequestHelperFactory__CLASSNAME = 'admin.taghelpers.StaticPagesRequestHelper';
my $jsf_StaticPagesRequestHelperFactory__FACTORYNAME = 'StaticPagesRequestHelperFactory';

class admin::taghelpers::StaticPagesRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_StaticPagesRequestHelperFactory or admin::taghelpers::StaticPagesRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesRequestHelperFactory;
        $jci_StaticPagesRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_StaticPagesRequestHelperFactory or admin::taghelpers::StaticPagesRequestHelperFactory.jclinit; $jsf_StaticPagesRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_StaticPagesRequestHelperFactory or admin::taghelpers::StaticPagesRequestHelperFactory.jclinit; $jsf_StaticPagesRequestHelperFactory__FACTORYNAME }

    method initFields_StaticPagesRequestHelperFactory() {
        self;
    }
    method jinit_StaticPagesRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_StaticPagesRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_StaticPagesRequestHelperFactory__FACTORYNAME, $jsf_StaticPagesRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::StaticPagesRequestHelperFactory', admin::taghelpers::StaticPagesRequestHelperFactory);

