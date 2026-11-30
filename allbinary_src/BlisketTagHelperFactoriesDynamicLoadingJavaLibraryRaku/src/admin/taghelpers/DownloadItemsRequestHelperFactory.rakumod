# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_DownloadItemsRequestHelperFactory;
my $jsf_DownloadItemsRequestHelperFactory__CLASSNAME = 'admin.taghelpers.DownloadItemsRequestHelper';
my $jsf_DownloadItemsRequestHelperFactory__FACTORYNAME = 'DownloadItemsRequestHelperFactory';

class admin::taghelpers::DownloadItemsRequestHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_DownloadItemsRequestHelperFactory or admin::taghelpers::DownloadItemsRequestHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsRequestHelperFactory;
        $jci_DownloadItemsRequestHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_DownloadItemsRequestHelperFactory or admin::taghelpers::DownloadItemsRequestHelperFactory.jclinit; $jsf_DownloadItemsRequestHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_DownloadItemsRequestHelperFactory or admin::taghelpers::DownloadItemsRequestHelperFactory.jclinit; $jsf_DownloadItemsRequestHelperFactory__FACTORYNAME }

    method initFields_DownloadItemsRequestHelperFactory() {
        self;
    }
    method jinit_DownloadItemsRequestHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_DownloadItemsRequestHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_DownloadItemsRequestHelperFactory__FACTORYNAME, $jsf_DownloadItemsRequestHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::DownloadItemsRequestHelperFactory', admin::taghelpers::DownloadItemsRequestHelperFactory);

