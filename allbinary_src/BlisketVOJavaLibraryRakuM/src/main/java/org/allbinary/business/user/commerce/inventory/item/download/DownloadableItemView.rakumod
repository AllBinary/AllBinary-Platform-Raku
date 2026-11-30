# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.item.download
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::data::tree::dom::DomNodeInterface;
my $jci_DownloadableItemView;

class org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView is java::lang::Object does org::allbinary::data::tree::dom::DomNodeInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_commonStrings is rw = Any;
    has $.jf_downloadableItem is rw = Any;

    submethod TWEAK() { $jci_DownloadableItemView or org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView.jclinit; }

    method jclinit() {
        return if $jci_DownloadableItemView;
        $jci_DownloadableItemView = True;
    }

    method initFields_DownloadableItemView() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        self;
    }
    method jinit_DownloadableItemView_1($downloadableItem is copy) {
        self.jinit_Object_0();
        self.initFields_DownloadableItemView();
        $!jf_downloadableItem = $downloadableItem;
        self;
    }
    method toXmlNode_1($document is copy) {
        if (JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypes').jsget_LOGGING.contains_1(JR.c('org::allbinary::logic::communication::log::config::type::LogConfigTypeFactory').getInstance_0().jf_PRODUCTSEARCHLOGGING)) {
            $!jf_logUtil.putF_3($!jf_commonStrings.jf_START, self, 'toXmlNode');
        }
        my $hashMap = $!jf_downloadableItem.toHashMap_0();
        my $totalTime = $!jf_downloadableItem.getValidTime_0().longValue_0();
        my $calendar = JR.c('java::util::Calendar').getInstance_0();
        my $year = $calendar.get_1(JR.c('java::util::Calendar').jsget_YEAR);
        my $month = $calendar.get_1(JR.c('java::util::Calendar').jsget_MONTH);
        my $day = $calendar.get_1(JR.c('java::util::Calendar').jsget_DAY_OF_MONTH);
        my $hour = $calendar.get_1(JR.c('java::util::Calendar').jsget_HOUR);
        my $minute = $calendar.get_1(JR.c('java::util::Calendar').jsget_MINUTE);
        my $second = $calendar.get_1(JR.c('java::util::Calendar').jsget_SECOND);
        $calendar.setTimeInMillis_1(JR.i64($calendar.getTimeInMillis_0() + $totalTime));
        my $yearDelta = $calendar.get_1(JR.c('java::util::Calendar').jsget_YEAR);
        my $monthDelta = $calendar.get_1(JR.c('java::util::Calendar').jsget_MONTH);
        my $dayDelta = $calendar.get_1(JR.c('java::util::Calendar').jsget_DAY_OF_MONTH);
        my $hourDelta = $calendar.get_1(JR.c('java::util::Calendar').jsget_HOUR);
        my $minuteDelta = $calendar.get_1(JR.c('java::util::Calendar').jsget_MINUTE);
        my $secondDelta = $calendar.get_1(JR.c('java::util::Calendar').jsget_SECOND);
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_YEARS, JR.c('java::lang::Integer').valueOf_1(JR.i32($yearDelta - $year)));
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_MONTHS, JR.c('java::lang::Integer').valueOf_1(JR.i32($monthDelta - $month)));
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_DAYS, JR.c('java::lang::Integer').valueOf_1(JR.i32($dayDelta - $day)));
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_HOURS, JR.c('java::lang::Integer').valueOf_1(JR.i32($hourDelta - $hour)));
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_MINUTES, JR.c('java::lang::Integer').valueOf_1(JR.i32($minuteDelta - $minute)));
        $hashMap.put_2(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_VALID_TIME_SECONDS, JR.c('java::lang::Integer').valueOf_1(JR.i32($secondDelta - $second)));
        my $keySet = $hashMap.keySet_0();
        my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::item::download::DownloadItemData').jsget_NAME);
        my $stringUtil = JR.c('org::allbinary::logic::string::StringUtil').getInstance_0();
        my $nameArray = $keySet.toArray_0();
        my $size = $nameArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $name = $nameArray[$index];
            my $value = $hashMap.get_1($name);
            $value = $stringUtil.getNonNull_1($value);
            $node.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, $name, $value));
        }
        }
        return $node;
    }
    method toXmlDoc_0() {
        return Any;
    }
    method view_0() {
        return Any;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView', org::allbinary::business::user::commerce::inventory::item::download::DownloadableItemView);

