# Generated Code Do Not Modify
# package org.allbinary.business.user.commerce.inventory.basket
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasketReview;

class org::allbinary::business::user::commerce::inventory::basket::BasketReview is java::lang::Object {
    has $.jf_items is rw = Any;

    submethod TWEAK() { $jci_BasketReview or org::allbinary::business::user::commerce::inventory::basket::BasketReview.jclinit; }

    method jclinit() {
        return if $jci_BasketReview;
        $jci_BasketReview = True;
    }

    method initFields_BasketReview() {
        $!jf_items = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        self;
    }
    method jinit_BasketReview_0() {
        self.jinit_Object_0();
        self.initFields_BasketReview();
        self;
    }
    method isValid_0() {
        return True;
    }
    method addItem_1($item is copy) {
        $!jf_items.add_1($item);
    }
    method getItems_0() {
        return $!jf_items;
    }
    method removeItem_1($id is copy) {
        my $itemArray = $!jf_items.toArray_0();
        my $size = $itemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $itemArray[$index];
            if (($item.getId_0().compareTo_1($id) == 0)) {
                $!jf_items.remove_1($item);
            }
        }
        }
    }
    method adjustItem_2($id is copy, $num is copy) {
        my $itemArray = $!jf_items.toArray_0();
        my $size = $itemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $itemArray[$index];
            if (($item.getId_0().compareTo_1($id) == 0)) {
                $item.setNumber_1($num);
            }
        }
        }
    }
    method getTotalWeight_0() {
        my $weightFloat = 0.0e0;
        my $itemArray = $!jf_items.toArray_0();
        my $size = $itemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $itemArray[$index];
            $weightFloat = JR.f32($weightFloat + JR.f32($item.getWeight_0()).floatValue_0());
        }
        }
        return JR.f32($weightFloat).toString_0();
    }
    method getNumberOfItems_0() {
        return $!jf_items.size_0();
    }
    method getIds_0() {
        my $idSet = JR.c('java::util::HashSet').new.jinit_HashSet_0();
        my $itemArray = $!jf_items.toArray_0();
        my $size = $itemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $itemArray[$index];
            $idSet.add_1($item.getId_0());
        }
        }
        return $idSet;
    }
    method getNumberOf_1($id is copy) {
        my $itemArray = $!jf_items.toArray_0();
        my $size = $itemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $itemArray[$index];
            if (($item.getId_0().compareTo_1($id) == 0)) {
                return $item.getNumber_0();
            }
        }
        }
        return 0;
    }
    method toXmlNode_1($document is copy) {
        my $node = $document.createElement_1(JR.c('org::allbinary::business::user::commerce::inventory::basket::BasketData').jsget_BASKET);
        my $itemArray = $!jf_items.toArray_0();
        my $size = $itemArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $item = $itemArray[$index];
            $node.appendChild_1(JR.c('org::allbinary::business::user::commerce::inventory::item::ItemView').new.jinit_ItemView_2($item, JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0()).toXmlNode_1($document));
        }
        }
        return $node;
    }
}


JR.register('org::allbinary::business::user::commerce::inventory::basket::BasketReview', org::allbinary::business::user::commerce::inventory::basket::BasketReview);

