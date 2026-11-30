# Generated Code Do Not Modify
# package admin.taghelpers
use v6.d;
need JR;
need java::lang::Object;
need admin::taghelpers::TagHelperFactoryInterface;
my $jci_DownloadItemsHelperFactory;
my $jsf_DownloadItemsHelperFactory__CLASSNAME = 'admin.taghelpers.DownloadItemsHelper';
my $jsf_DownloadItemsHelperFactory__FACTORYNAME = 'DownloadItemsHelperFactory';

class admin::taghelpers::DownloadItemsHelperFactory is java::lang::Object does admin::taghelpers::TagHelperFactoryInterface {

    submethod TWEAK() { $jci_DownloadItemsHelperFactory or admin::taghelpers::DownloadItemsHelperFactory.jclinit; }

    method jclinit() {
        return if $jci_DownloadItemsHelperFactory;
        $jci_DownloadItemsHelperFactory = True;
    }
    method jsget_CLASSNAME() is rw { $jci_DownloadItemsHelperFactory or admin::taghelpers::DownloadItemsHelperFactory.jclinit; $jsf_DownloadItemsHelperFactory__CLASSNAME }
    method jsget_FACTORYNAME() is rw { $jci_DownloadItemsHelperFactory or admin::taghelpers::DownloadItemsHelperFactory.jclinit; $jsf_DownloadItemsHelperFactory__FACTORYNAME }

    method initFields_DownloadItemsHelperFactory() {
        self;
    }
    method jinit_DownloadItemsHelperFactory_0() {
        self.jinit_Object_0();
        self.initFields_DownloadItemsHelperFactory();
        self;
    }
    method getInstance_2($hashMap is copy, $pageContext is copy) {
        return JR.c('admin::taghelpers::HelperFactory').getInstance_4($jsf_DownloadItemsHelperFactory__FACTORYNAME, $jsf_DownloadItemsHelperFactory__CLASSNAME, $hashMap, $pageContext);
    }
}


JR.register('admin::taghelpers::DownloadItemsHelperFactory', admin::taghelpers::DownloadItemsHelperFactory);

