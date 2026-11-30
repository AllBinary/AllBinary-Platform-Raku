# Generated Code Do Not Modify
# package org.allbinary.logic.control.search
use v6.d;
need JR;
need java::lang::Object;
my $jci_SearchParams;

class org::allbinary::logic::control::search::SearchParams is java::lang::Object {
    has $.jf_columnsAndSearchValues is rw = Any;
    has $.jf_order is rw = Any;
    has $.jf_sortBy is rw = Any;
    has $.jf_listLength is rw = Any;
    has $.jf_startPage is rw = Any;
    has $.jf_endPage is rw = Any;

    submethod TWEAK() { $jci_SearchParams or org::allbinary::logic::control::search::SearchParams.jclinit; }

    method jclinit() {
        return if $jci_SearchParams;
        $jci_SearchParams = True;
    }

    method initFields_SearchParams() {
        self;
    }
    method jinit_SearchParams_1($request is copy) {
        self.jinit_Object_0();
        self.initFields_SearchParams();
        $!jf_columnsAndSearchValues = JR.c('org::allbinary::logic::StdUtil').getInstance_0().createHashMap_0();
        self.setLength_1($request.getParameter_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_LENGTH));
        self.setOrder_1($request.getParameter_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_ORDER));
        my $page = $request.getParameter_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_PAGE);
        self.setStartPage_1($page);
        self.setEndPage_1($page);
        self.setSortBy_1($request.getParameter_1(JR.c('org::allbinary::logic::control::search::SearchData').jsget_SORTBY));
        my $index = 0;
        my $columnName = $request.getParameter_1((JR.s(JR.c('org::allbinary::logic::control::search::SearchData').jsget_COLUMNNAME) ~ JR.s('[0]')));
        my $columnValue = $request.getParameter_1((JR.s(JR.c('org::allbinary::logic::control::search::SearchData').jsget_COLUMNVALUE) ~ JR.s('[0]')));
        while ((($columnName).defined)) {
            self.add_2($columnName, $columnValue);
            JR.inc('INT', $index, 1);
            $columnName = $request.getParameter_1((JR.s((JR.s((JR.s(JR.c('org::allbinary::logic::control::search::SearchData').jsget_COLUMNNAME) ~ JR.s('['))) ~ JR.str($index))) ~ JR.s(']')));
            $columnValue = $request.getParameter_1((JR.s((JR.s((JR.s(JR.c('org::allbinary::logic::control::search::SearchData').jsget_COLUMNVALUE) ~ JR.s('['))) ~ JR.str($index))) ~ JR.s(']')));
        }
        self;
    }
    method add_2($column is copy, $value is copy) {
        $!jf_columnsAndSearchValues.put_2($column, $value);
    }
    method setOrder_1($value is copy) {
        $!jf_order = $value;
    }
    method setSortBy_1($value is copy) {
        $!jf_sortBy = $value;
    }
    method setLength_1($value is copy) {
        $!jf_listLength = $value;
    }
    method setStartPage_1($value is copy) {
        $!jf_startPage = $value;
    }
    method setEndPage_1($value is copy) {
        $!jf_endPage = $value;
    }
    method get_0() {
        return $!jf_columnsAndSearchValues;
    }
    method getOrder_0() {
        return $!jf_order;
    }
    method getSortBy_0() {
        return $!jf_sortBy;
    }
    method getLength_0() {
        return $!jf_listLength;
    }
    method getLengthInt_0() {
        if ((($!jf_listLength).defined)) {
            return $!jf_listLength;
        } else {
            return 0;
        }
    }
    method getStartPage_0() {
        return $!jf_startPage;
    }
    method getEndPage_0() {
        return $!jf_endPage;
    }
    method getStartPageInt_0() {
        if ((($!jf_startPage).defined)) {
            return $!jf_startPage;
        } else {
            return 0;
        }
    }
    method getEndPageInt_0() {
        if ((($!jf_endPage).defined)) {
            return $!jf_endPage;
        } else {
            return 0;
        }
    }
    method getParamsNode_1($document is copy) {
        my $paramsNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_PARAMS, JR.c('org::allbinary::logic::control::search::SearchData').jsget_PARAMS);
        $paramsNode.appendChild_1(self.getFieldsNode_1($document));
        $paramsNode.appendChild_1(self.getOrderNode_1($document));
        $paramsNode.appendChild_1(self.getSortByNode_1($document));
        $paramsNode.appendChild_1(self.getLengthNode_1($document));
        return $paramsNode;
    }
    method getFieldsNode_1($document is copy) {
        my $fieldsNode = JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_FIELDS, $!jf_columnsAndSearchValues.size_0().toString_0());
        my $set = $!jf_columnsAndSearchValues.keySet_0();
        my $searchValueArray = $set.toArray_0();
        my $size = $searchValueArray.elems;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            my $key = $searchValueArray[$index];
            my $searchValue = $!jf_columnsAndSearchValues.get_1($key);
            $fieldsNode.appendChild_1(JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_4($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_FIELD, $key, JR.c('org::allbinary::data::tree::dom::ToDomHelper').convertNull_1($searchValue)));
        }
        }
        return $fieldsNode;
    }
    method getOrderNode_1($document is copy) {
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_ORDER, JR.c('org::allbinary::data::tree::dom::ToDomHelper').convertNull_1(self.getOrder_0()));
    }
    method getSortByNode_1($document is copy) {
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_SORTBY, JR.c('org::allbinary::data::tree::dom::ToDomHelper').convertNull_1(self.getSortBy_0()));
    }
    method getLengthNode_1($document is copy) {
        return JR.c('org::allbinary::data::tree::dom::ModDomHelper').createNameValueNodes_3($document, JR.c('org::allbinary::logic::control::search::SearchData').jsget_LENGTH, JR.c('org::allbinary::data::tree::dom::ToDomHelper').convertNull_1(self.getLength_0()));
    }
}


JR.register('org::allbinary::logic::control::search::SearchParams', org::allbinary::logic::control::search::SearchParams);

