# Generated Code Do Not Modify
# package views.admin.inventory.download
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::communication::http::request::RequestMapInterface;
my $jci_DownloadableInventoryItemView;
my $jsf_DownloadableInventoryItemView__TYPE_ID = 11;

class views::admin::inventory::download::DownloadableInventoryItemView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::communication::http::request::RequestMapInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_id is rw = Any;
    has $.jf_itemInterface is rw = Any;
    has $.jf_downloadableItem is rw = Any;
    has $.jf_requestHashMap is rw = Any;

    submethod TWEAK() { $jci_DownloadableInventoryItemView or views::admin::inventory::download::DownloadableInventoryItemView.jclinit; }

    method jclinit() {
        return if $jci_DownloadableInventoryItemView;
        $jci_DownloadableInventoryItemView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }
    method jsget_TYPE_ID() is rw { $jci_DownloadableInventoryItemView or views::admin::inventory::download::DownloadableInventoryItemView.jclinit; $jsf_DownloadableInventoryItemView__TYPE_ID }

    method initFields_DownloadableInventoryItemView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_DownloadableInventoryItemView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_DownloadableInventoryItemView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        self.getFormData_0();
        self;
    }
    method jinit_DownloadableInventoryItemView_2($transformInfoInterface is copy, $empty is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_DownloadableInventoryItemView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        self;
    }
    method getTypeId_0() {
        return $jsf_DownloadableInventoryItemView__TYPE_ID;
    }
    method getFormData_0() {
        self.setRequestHashMap_1(JR.c('org::allbinary::logic::communication::http::request::MultipartRequestParams').new.jinit_MultipartRequestParams_1($!jf_request).toHashMap_0());
        $!jf_id = self.getRequestHashMap_0().get_1($!jf_basicItemData.jf_ID);
    }
    method addDomNodeInterfaces_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        if ((($!jf_downloadableItem).defined)) {
            $vector.add_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView').new.jinit_DownloadableItemView_1($!jf_downloadableItem));
        }
        self.addDomNodeInterface_1(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemView').new.jinit_BasicItemView_2($!jf_itemInterface, $vector));
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN77154 = JR.caught($_);
                if (JR.instanceOf($jcaughtN77154, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN77154;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN77154);
                }
            } }
        }
    }
    method processFile_1($fileItem is copy) {
        my $fileName = $fileItem.getName_0();
        my $fullPath = self.getItemFilePath_0();
        my $itemResourceFile = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($fullPath);
        $itemResourceFile.mkdir_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($fullPath);
        $stringBuffer.append_1($fileName);
        $!jf_logUtil.putF_3((JR.s('FileName: ') ~ JR.s($fileName)), self, 'processFile()');
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($stringBuffer.toString_0());
        $!jf_logUtil.putF_3($file.getPath_0(), self, 'processFiles()');
        $file.createNewFile_0();
        my $byteArray = $fileItem.get_0();
        JR.c('org::allbinary::logic::io::file::FileUtil').getInstance_0().write_2(JR.c('java::io::ByteArrayInputStream').new.jinit_ByteArrayInputStream_1($byteArray), $file);
    }
    method unzip_1($fileItem is copy) {
        my $fileName = $fileItem.getName_0();
        my $fullPath = self.getItemFilePath_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($fullPath);
        $stringBuffer.append_1($fileName);
        $!jf_logUtil.putF_3((JR.s('FileName: ') ~ JR.s($fileName)), self, 'unzip()');
        my $file = JR.c('org::allbinary::logic::io::file::AbFile').createAbFile_1($stringBuffer.toString_0());
        $!jf_logUtil.putF_3($file.getPath_0(), self, 'unzip()');
        JR.c('org::allbinary::logic::io::file::zip::ZipFileUtil').getInstance_0().unzip_3($fullPath, $file, $fileName);
    }
    method getItemFilePath_0() {
        my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
        my $filePathData = JR.c('org::allbinary::logic::io::file::FilePathData').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.c('org::allbinary::globals::URLGLOBALS').getWebappPath_0());
        $stringBuffer.append_1($storeFrontInterface.getCurrentHostNamePath_0());
        $stringBuffer.append_1($!jf_itemInterface.getCategory_0());
        $stringBuffer.appendchar_1($filePathData.jf_SEPARATORCHAR);
        $stringBuffer.append_1($!jf_itemInterface.getId_0());
        $stringBuffer.appendchar_1($filePathData.jf_SEPARATORCHAR);
        $stringBuffer.append_1($!jf_downloadableItem.getId_0());
        $stringBuffer.appendchar_1($filePathData.jf_SEPARATORCHAR);
        return $stringBuffer.toString_0();
    }
    method setRequestHashMap_1($requestHashMap is copy) {
        $!jf_requestHashMap = $requestHashMap;
    }
    method getRequestHashMap_0() {
        return $!jf_requestHashMap;
    }
    method getDownloadableItem_0() {
        return $!jf_downloadableItem;
    }
}


JR.register('views::admin::inventory::download::DownloadableInventoryItemView', views::admin::inventory::download::DownloadableInventoryItemView);

