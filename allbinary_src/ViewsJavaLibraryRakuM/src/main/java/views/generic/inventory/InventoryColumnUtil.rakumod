# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventoryColumnUtil;
my $jsf_InventoryColumnUtil__instance = Any;

class views::generic::inventory::InventoryColumnUtil is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicItemData is rw = Any;

    submethod TWEAK() { $jci_InventoryColumnUtil or views::generic::inventory::InventoryColumnUtil.jclinit; }

    method jclinit() {
        return if $jci_InventoryColumnUtil;
        $jci_InventoryColumnUtil = True;
        $jsf_InventoryColumnUtil__instance = JR.c('views::generic::inventory::InventoryColumnUtil').new.jinit_InventoryColumnUtil_0();
    }
    method jsget_instance() is rw { $jci_InventoryColumnUtil or views::generic::inventory::InventoryColumnUtil.jclinit; $jsf_InventoryColumnUtil__instance }

    method initFields_InventoryColumnUtil() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicItemData = JR.c('org::allbinary::business::user::commerce::inventory::item::BasicItemData').getInstance_0();
        self;
    }

    method jinit_InventoryColumnUtil_0() {
        self.jinit_Object_0();
        self.initFields_InventoryColumnUtil();
        self;
    }
    method getInstance_0() {
        $jci_InventoryColumnUtil or views::generic::inventory::InventoryColumnUtil.jclinit;
        return $jsf_InventoryColumnUtil__instance;
    }
    method getColumnWhereLike_3($inventoryEntity is copy, $category is copy, $column is copy) {
        $!jf_logUtil.putF_3((JR.s('Start Category: ') ~ JR.s($category)), self, 'getKeywords');
        my $keywords = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $vectorOfHashMaps = $inventoryEntity.getAllRows_0();
        my $size = $vectorOfHashMaps.size_0();
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $hashMap = $vectorOfHashMaps.get_1($index);
            my $categoryName = $hashMap.get_1($!jf_basicItemData.jf_CATEGORY);
            if (((!JR.c('org::allbinary::logic::string::StringValidationUtil').getInstance_0().isEmpty_1($categoryName)) && $categoryName.startsWith_1($category))) {
                $keywords.add_1($hashMap.get_1($column));
            }
        }
        }
        return $keywords;
    }
}


JR.register('views::generic::inventory::InventoryColumnUtil', views::generic::inventory::InventoryColumnUtil);

