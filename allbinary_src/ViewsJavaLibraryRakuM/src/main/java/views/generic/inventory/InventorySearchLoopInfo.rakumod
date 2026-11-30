# Generated Code Do Not Modify
# package views.generic.inventory
use v6.d;
need JR;
need java::lang::Object;
my $jci_InventorySearchLoopInfo;

class views::generic::inventory::InventorySearchLoopInfo is java::lang::Object {
    has $.jf_lastPage is rw = 0;
    has $.jf_currentPage is rw = 0;
    has $.jf_numberOfResultsOnCurrentPage is rw = 0;
    has $.jf_numberOfResults is rw = 0;
    has $.jf_CURRENT is rw = Any;
    has $.jf_NUM is rw = Any;
    has $.jf_LAST is rw = Any;

    submethod TWEAK() { $jci_InventorySearchLoopInfo or views::generic::inventory::InventorySearchLoopInfo.jclinit; }

    method jclinit() {
        return if $jci_InventorySearchLoopInfo;
        $jci_InventorySearchLoopInfo = True;
    }

    method initFields_InventorySearchLoopInfo() {
        $!jf_lastPage = JR.i32(-1);
        $!jf_currentPage = JR.i32(-1);
        $!jf_numberOfResultsOnCurrentPage = 0;
        $!jf_numberOfResults = 0;
        $!jf_CURRENT = 'current: ';
        $!jf_NUM = ' num: ';
        $!jf_LAST = ' last: ';
        self;
    }

    method jinit_InventorySearchLoopInfo_0() {
        self.jinit_Object_0();
        self.initFields_InventorySearchLoopInfo();
        self;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1($!jf_CURRENT);
        $stringBuffer.appendint_1($!jf_currentPage);
        $stringBuffer.append_1($!jf_NUM);
        $stringBuffer.appendint_1($!jf_numberOfResults);
        $stringBuffer.append_1($!jf_LAST);
        $stringBuffer.appendint_1($!jf_lastPage);
        return $stringBuffer.toString_0();
    }
}


JR.register('views::generic::inventory::InventorySearchLoopInfo', views::generic::inventory::InventorySearchLoopInfo);

