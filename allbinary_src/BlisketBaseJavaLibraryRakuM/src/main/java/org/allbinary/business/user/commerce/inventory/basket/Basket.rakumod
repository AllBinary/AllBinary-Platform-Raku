# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.basket
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::business::user::commerce::inventory::basket::BasketInterface;
need java::io::Serializable;
my $jci_Basket;

class org::allbinary::business::user::commerce::inventory::basket::Basket is java::lang::Object does org::allbinary::business::user::commerce::inventory::basket::BasketInterface does java::io::Serializable {
    has $.jf_items is rw = Any;

    submethod TWEAK() { $jci_Basket or org::allbinary::business::user::commerce::inventory::basket::Basket.jclinit; }

    method jclinit() {
        return if $jci_Basket;
        $jci_Basket = True;
    }

    method initFields_Basket() {
        $!jf_items = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self;
    }
    method jinit_Basket_0() {
        self.jinit_Object_0();
        self.initFields_Basket();
        self;
    }
    method addItem_2($id is copy, $num is copy) {
        if ($!jf_items.containsKey_1($id)) {
            my $oldNumStr = JR.newString($!jf_items.get_1($id));
            my $oldNumInt = JR.c('java::lang::Integer').valueOf_1($oldNumStr);
            my $numInt = JR.c('java::lang::Integer').valueOf_1($num);
            my $newNumInt = JR.i32($oldNumInt.intValue_0() + $numInt.intValue_0());
            $!jf_items.put_2($id, $newNumInt.toString_0());
        } else {
            $!jf_items.put_2($id, $num);
        }
    }
    method removeItem_1($id is copy) {
        $!jf_items.remove_1($id);
    }
    method adjustItem_2($id is copy, $num is copy) {
        if ((JR.c('java::lang::Integer').valueOf_1($num).intValue_0() > 0)) {
            $!jf_items.put_2($id, $num);
        } else {
            $!jf_items.remove_1($id);
        }
    }
    method getTotalWeight_0() {
        my $itemsAndNumberInBasket = self.getItems_0();
        my $totalWeight = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        if (($itemsAndNumberInBasket.size_0() > 0)) {
            my $items = $itemsAndNumberInBasket.keySet_0();
            my $product = Any;
            my $weightFloat = Any;
            my $itemArray = $items.toArray_0();
            my $size = $itemArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                $product = JR.newString($itemArray[$index]);
                $weightFloat = JR.f32(JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntity').new.jinit_InventoryEntity_0().getWeight_1($product));
                $weightFloat = JR.f32(JR.f32(self.getNumberOf_1($product).floatValue_0() * $weightFloat.floatValue_0()));
                $totalWeight.add_1($weightFloat.toString_0());
            }
            }
        }
        return $totalWeight.toString_0();
    }
    method getNumberOfItems_0() {
        return $!jf_items.size_0();
    }
    method getIds_0() {
        my $set = $!jf_items.keySet_0();
        return $set;
    }
    method getItems_0() {
        return $!jf_items;
    }
    method getNumberOf_1($product is copy) {
        my $numStr = $!jf_items.get_1($product);
        return JR.c('java::lang::Integer').valueOf_1($numStr);
    }
    method getSubTotal_0() {
        my $itemsAndNumberInBasket = self.getItems_0();
        my $subTotal = JR.c('org::allbinary::business::user::commerce::money::Money').new.jinit_Money_0();
        if (($itemsAndNumberInBasket.size_0() > 0)) {
            my $items = $itemsAndNumberInBasket.keySet_0();
            my $inventoryEntityFactory = JR.c('org::allbinary::data::tables::user::commerce::inventory::item::InventoryEntityFactory').getInstance_0();
            my $inventoryEntity = $inventoryEntityFactory.getInventoryEntityInstance_0();
            my $itemArray = $items.toArray_0();
            my $size = $itemArray.elems;
            {
                my $index = 0;
                loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                my $product = JR.newString($itemArray[$index]);
                my $itemInterface = $inventoryEntity.getItem_1($product);
                my $productTotal = $itemInterface.getPrice_0();
                $productTotal.multiply_1(self.getNumberOf_1($product).intValue_0());
                $subTotal.add_1($productTotal.toString_0());
            }
            }
        }
        return $subTotal;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::basket::Basket', org::allbinary::business::user::commerce::inventory::basket::Basket);

