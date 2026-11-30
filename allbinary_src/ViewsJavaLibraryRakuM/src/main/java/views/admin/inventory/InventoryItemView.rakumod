# Generated Code Do Not Modify
# package views.admin.inventory
use v6.d;
need JR;
need java::lang::Object;
need views::business::context::modules::storefront::HttpStoreComponentView;
need org::allbinary::logic::communication::http::request::RequestMapInterface;
my $jci_InventoryItemView;
my $jsf_InventoryItemView__TYPE_ID = 10;

class views::admin::inventory::InventoryItemView is views::business::context::modules::storefront::HttpStoreComponentView does org::allbinary::logic::communication::http::request::RequestMapInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;
    has $.jf_request is rw = Any;
    has $.jf_imageFileName is rw = Any;
    has $.jf_mediaData is rw = Any;
    has $.jf_itemInterface is rw = Any;
    has $.jf_downloadableItemVector is rw = Any;
    has $.jf_requestHashMap is rw = Any;

    submethod TWEAK() { $jci_InventoryItemView or views::admin::inventory::InventoryItemView.jclinit; }

    method jclinit() {
        return if $jci_InventoryItemView;
        $jci_InventoryItemView = True;
        views::business::context::modules::storefront::HttpStoreComponentView.jclinit;
    }
    method jsget_TYPE_ID() is rw { $jci_InventoryItemView or views::admin::inventory::InventoryItemView.jclinit; $jsf_InventoryItemView__TYPE_ID }

    method initFields_InventoryItemView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }
    method jinit_InventoryItemView_1($transformInfoInterface is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_InventoryItemView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        self.getFormData_0();
        self;
    }
    method jinit_InventoryItemView_2($transformInfoInterface is copy, $empty is copy) {
        self.jinit_HttpStoreComponentView_1($transformInfoInterface);
        self.initFields_InventoryItemView();
        $!jf_request = self.getPageContext_0().getRequest_0();
        self;
    }
    method getTypeId_0() {
        return $jsf_InventoryItemView__TYPE_ID;
    }
    method getFormData_0() {
        self.setRequestHashMap_1(JR.c('org::allbinary::logic::communication::http::request::MultipartRequestParams').new.jinit_MultipartRequestParams_1($!jf_request).toHashMap_0());
        my $imageFileItemObject = self.getRequestHashMap_0().get_1($!jf_basicItemData.jf_IMAGE);
        if (JR.c('org::allbinary::logic::communication::http::file::upload::HttpFileUploadUtil').getInstance_0().isValid_1($imageFileItemObject)) {
            my $fileItem = $imageFileItemObject;
            if (((($fileItem).defined) && ($fileItem.getSize_0() > 1))) {
                $!jf_imageFileName = JR.c('org::allbinary::logic::communication::http::request::HttpRequestUtil').getInstance_0().generateFileName_1($fileItem.getName_0());
                my $pathData = JR.c('org::allbinary::logic::io::path::AbPathData').getInstance_0();
                my $pathUtil = JR.c('org::allbinary::logic::io::path::PathUtil').getInstance_0();
                $!jf_mediaData = JR.c('org::allbinary::logic::visual::media::MediaData').get_1($pathData.getExtension_1($!jf_imageFileName));
                $!jf_imageFileName = $pathUtil.getWithoutExtension_1($!jf_imageFileName);
                if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                    my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
                    $stringBuffer.append_1('Uploaded File Data: ');
                    $stringBuffer.append_1($!jf_imageFileName);
                    $stringBuffer.append_1(' Extension: ');
                    $stringBuffer.append_1($!jf_mediaData.getName_0());
                    $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, 'getFormData()');
                }
            }
        }
        $!jf_itemInterface = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItem').new.jinit_BasicItem_1(self.getRequestHashMap_0());
    }
    method addDomNodeInterfaces_0() {
        my $vector = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $downloadableItem = Any;
        my $size = $!jf_downloadableItemVector.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $downloadableItem = $!jf_downloadableItemVector.get_1($index);
            $vector.add_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView').new.jinit_DownloadableItemView_1($downloadableItem));
        }
        }
        self.addDomNodeInterface_1(JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemView').new.jinit_BasicItemView_2($!jf_itemInterface, $vector));
    }
    method getItemInterface_0() {
        return $!jf_itemInterface;
    }
    method view_0() {
        {
            self.addDomNodeInterfaces_0();
            return self.views::business::context::modules::storefront::HttpStoreComponentView::view_0();
            CATCH { default {
                my $jcaughtN76818 = JR.caught($_);
                if (JR.instanceOf($jcaughtN76818, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN76818;
            if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_VIEWERROR)) {
                $!jf_logUtil.put_4(self.jf_commonStrings.jf_EXCEPTION, self, 'view()', $e);
            }
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN76818);
                }
            } }
        }
    }
    method processImageFiles_0() {
        my $set = self.getRequestHashMap_0().keySet_0();
        my $fieldNameArray = $set.toArray_0();
        my $size = $fieldNameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $fieldName = $fieldNameArray[$index];
            if (($fieldName.compareTo_1($!jf_basicItemData.jf_IMAGE) == 0)) {
                my $storeFrontInterface = JR.c('org::allbinary::business::context::modules::storefront::StoreFrontFactory').getInstance_1(self.getWeblisketSession_0().getStoreName_0());
                my $inventoryUploadMediaUtil = JR.c('views::admin::inventory::InventoryUploadMediaUtil').new.jinit_InventoryUploadMediaUtil_2($storeFrontInterface, $!jf_itemInterface);
                my $fileItem = self.getRequestHashMap_0().get_1($!jf_basicItemData.jf_IMAGE);
                $!jf_itemInterface = $inventoryUploadMediaUtil.saveFiles_3($fileItem.get_0(), $!jf_imageFileName, $!jf_mediaData);
            }
        }
        }
    }
    method setRequestHashMap_1($requestHashMap is copy) {
        $!jf_requestHashMap = $requestHashMap;
    }
    method getRequestHashMap_0() {
        return $!jf_requestHashMap;
    }
}


JR.register('views::admin::inventory::InventoryItemView', views::admin::inventory::InventoryItemView);

