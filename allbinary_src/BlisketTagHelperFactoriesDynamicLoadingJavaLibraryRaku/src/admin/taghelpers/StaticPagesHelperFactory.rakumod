# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_StaticPagesHelperFactory;
my $jsf_StaticPagesHelperFactory__CLASSNAME = 'admin.taghelpers.StaticPagesHelper';
my $jsf_StaticPagesHelperFactory__FACTORYNAME = 'StaticPagesHelperFactory';

class admin::taghelpers::StaticPagesHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_StaticPagesHelperFactory or admin::taghelpers::StaticPagesHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_StaticPagesHelperFactory;
        $jci_StaticPagesHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_StaticPagesHelperFactory or admin::taghelpers::StaticPagesHelperFactory.jclinit; $jsf_StaticPagesHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_StaticPagesHelperFactory or admin::taghelpers::StaticPagesHelperFactory.jclinit; $jsf_StaticPagesHelperFactory__FACTORYNAME }

    method initFields_StaticPagesHelperFactory() {
        self;
    }
    method jinit_StaticPagesHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_StaticPagesHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_StaticPagesHelperFactory__FACTORYNAME, $jsf_StaticPagesHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::StaticPagesHelperFactory', admin::taghelpers::StaticPagesHelperFactory);

