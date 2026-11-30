# Generated Code Do Not Modify
# package taghelpers.transform.info
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_TransformInfoHelperFactory;
my $jsf_TransformInfoHelperFactory__CLASSNAME = 'taghelpers.transform.info.TransformInfoHelper';
my $jsf_TransformInfoHelperFactory__FACTORYNAME = 'TransformInfoHelperFactory';

class taghelpers::transform::info::TransformInfoHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_TransformInfoHelperFactory or taghelpers::transform::info::TransformInfoHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_TransformInfoHelperFactory;
        $jci_TransformInfoHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_TransformInfoHelperFactory or taghelpers::transform::info::TransformInfoHelperFactory.jclinit; $jsf_TransformInfoHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_TransformInfoHelperFactory or taghelpers::transform::info::TransformInfoHelperFactory.jclinit; $jsf_TransformInfoHelperFactory__FACTORYNAME }

    method initFields_TransformInfoHelperFactory() {
        self;
    }
    method jinit_TransformInfoHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_TransformInfoHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_TransformInfoHelperFactory__FACTORYNAME, $jsf_TransformInfoHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('taghelpers::transform::info::TransformInfoHelperFactory', taghelpers::transform::info::TransformInfoHelperFactory);

