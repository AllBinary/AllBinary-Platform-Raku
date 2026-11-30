# Generated Code Do Not Modify
# package org.allbinary.logic.control.search
use v6.d;
need JR;
need java::lang::Object;
my $jci_SearchData;
my $jsf_SearchData__TOTAL_NUMBER_PAGES = 'SEARCHDATA_TOTALNUMBEROFPAGES';
my $jsf_SearchData__TOTAL_NUMBER_ITEMS_ON_THIS_PAGE = 'SEARCHDATA_TOTALNUMBEROFITEMSONTHISPAGE';
my $jsf_SearchData__TOTAL_NUMBER_ITEMS = 'SEARCHDATA_TOTALNUMBEROFITEMS';
my $jsf_SearchData__DEFAULT_PAGE_LENGTH = 10;
my $jsf_SearchData__GENERATESTATICPAGES = 'Generate Static Pages';
my $jsf_SearchData__SEARCHBYSUMMARY = 'Search By Summary';
my $jsf_SearchData__SEARCHBYDESCRIPTION = 'Search By Description';
my $jsf_SearchData__SEARCHBYCATEGORY = 'Search By Category';
my $jsf_SearchData__SEARCHCATEGORIES = 'Search Categories';
my $jsf_SearchData__FILENAME = 'SEARCHDATA_BASEFILENAME';
my $jsf_SearchData__COLUMNNAME = 'COLUMN_NAME';
my $jsf_SearchData__COLUMNVALUE = 'COLUMN_VALUE';
my $jsf_SearchData__PARAMS = 'SEARCHDATA_PARAMS';
my $jsf_SearchData__LENGTH = 'SEARCHDATA_LENGTH';
my $jsf_SearchData__ORDER = 'SEARCHDATA_ORDER';
my $jsf_SearchData__PAGE = 'SEARCHDATA_PAGE';
my $jsf_SearchData__FIELDS = 'SEARCHDATA_FIELDS';
my $jsf_SearchData__FIELD = 'SEARCHDATA_FIELD';
my $jsf_SearchData__SORTBY = 'SEARCHDATA_SORTBY';
my $jsf_SearchData__TYPE = 'SEARCHDATA_TYPE';
my $jsf_SearchData__PAGE_INFO = 'pageInfo';
my $jsf_SearchData__SEARCH = 'search';
my $jsf_SearchData__MAKEPUBLIC = 'Make Public';

class org::allbinary::logic::control::search::SearchData is java::lang::Object {

    submethod TWEAK() { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; }

    method jclinit() {
        return if $jci_SearchData;
        $jci_SearchData = True;
    }
    method jsget_TOTAL_NUMBER_PAGES() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__TOTAL_NUMBER_PAGES }
    method jsget_TOTAL_NUMBER_ITEMS_ON_THIS_PAGE() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__TOTAL_NUMBER_ITEMS_ON_THIS_PAGE }
    method jsget_TOTAL_NUMBER_ITEMS() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__TOTAL_NUMBER_ITEMS }
    method jsget_DEFAULT_PAGE_LENGTH() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__DEFAULT_PAGE_LENGTH }
    method jsget_GENERATESTATICPAGES() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__GENERATESTATICPAGES }
    method jsget_SEARCHBYSUMMARY() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__SEARCHBYSUMMARY }
    method jsget_SEARCHBYDESCRIPTION() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__SEARCHBYDESCRIPTION }
    method jsget_SEARCHBYCATEGORY() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__SEARCHBYCATEGORY }
    method jsget_SEARCHCATEGORIES() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__SEARCHCATEGORIES }
    method jsget_FILENAME() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__FILENAME }
    method jsget_COLUMNNAME() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__COLUMNNAME }
    method jsget_COLUMNVALUE() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__COLUMNVALUE }
    method jsget_PARAMS() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__PARAMS }
    method jsget_LENGTH() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__LENGTH }
    method jsget_ORDER() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__ORDER }
    method jsget_PAGE() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__PAGE }
    method jsget_FIELDS() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__FIELDS }
    method jsget_FIELD() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__FIELD }
    method jsget_SORTBY() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__SORTBY }
    method jsget_TYPE() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__TYPE }
    method jsget_PAGE_INFO() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__PAGE_INFO }
    method jsget_SEARCH() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__SEARCH }
    method jsget_MAKEPUBLIC() is rw { $jci_SearchData or org::allbinary::logic::control::search::SearchData.jclinit; $jsf_SearchData__MAKEPUBLIC }

    method initFields_SearchData() {
        self;
    }
    method jinit_SearchData_0() {
        self.jinit_Object_0();
        self.initFields_SearchData();
        self;
    }
}


JR.register('org::allbinary::logic::control::search::SearchData', org::allbinary::logic::control::search::SearchData);

