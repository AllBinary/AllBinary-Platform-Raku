# Generated Code Do Not Modify
# package taghelpers.transform.info
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_TransformInfoRequestHelperFactory;
my $jsf_TransformInfoRequestHelperFactory__CLASSNAME = 'taghelpers.transform.info.TransformInfoRequestHelper';
my $jsf_TransformInfoRequestHelperFactory__FACTORYNAME = 'TransformInfoRequestHelperFactory';

class taghelpers::transform::info::TransformInfoRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_TransformInfoRequestHelperFactory or taghelpers::transform::info::TransformInfoRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoRequestHelperFactory;
        $jci_TransformInfoRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_TransformInfoRequestHelperFactory or taghelpers::transform::info::TransformInfoRequestHelperFactory.jclinit; $jsf_TransformInfoRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_TransformInfoRequestHelperFactory or taghelpers::transform::info::TransformInfoRequestHelperFactory.jclinit; $jsf_TransformInfoRequestHelperFactory__FACTORYNAME }

    method initFields_TransformInfoRequestHelperFactory() {
        self;
    }
    method jinit_TransformInfoRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_TransformInfoRequestHelperFactory__FACTORYNAME, $jsf_TransformInfoRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('taghelpers::transform::info::TransformInfoRequestHelperFactory', taghelpers::transform::info::TransformInfoRequestHelperFactory);

