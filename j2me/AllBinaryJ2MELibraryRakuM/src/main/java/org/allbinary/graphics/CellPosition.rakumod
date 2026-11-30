# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::graph::V;
my $jci_CellPosition;

class org::allbinary::graphics::CellPosition is org::allbinary::graph::V {
    has $.jf_id is rw = 0;
    has $.jf_column is rw = 0;
    has $.jf_row is rw = 0;

    submethod TWEAK() { $jci_CellPosition or org::allbinary::graphics::CellPosition.jclinit; }

    method jclinit() {
        return if $jci_CellPosition;
        $jci_CellPosition = True;
        org::allbinary::graph::V.jclinit;
    }

    method initFields_CellPosition() {
        self;
    }
    method jinit_CellPosition_4($column is copy, $row is copy, $columns is copy, $rows is copy) {
        self.jinit_V_0();
        self.initFields_CellPosition();
        $!jf_column = $column;
        $!jf_row = $row;
        $!jf_id = JR.i32((JR.i32($row * $columns)) + $column);
        self;
    }
    method getColumn_0() {
        return $!jf_column;
    }
    method getRow_0() {
        return $!jf_row;
    }
    method toString_0() {
        return JR.c('org::allbinary::graphics::CellPosition').toStringColRow_2(self.getColumn_0(), self.getRow_0());
    }
    method toStringCellPosition_1($basicGeographicMapCellPosition is copy) {
        $jci_CellPosition or org::allbinary::graphics::CellPosition.jclinit;
        return JR.c('org::allbinary::graphics::CellPosition').toStringColRow_2($basicGeographicMapCellPosition.getColumn_0(), $basicGeographicMapCellPosition.getRow_0());
    }
    method toStringColRow_2($i_column is copy, $i_row is copy) {
        $jci_CellPosition or org::allbinary::graphics::CellPosition.jclinit;
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
        $stringBuffer.append_1($commonSeps.jf_PARENTHESIS_OPEN);
        $stringBuffer.appendint_1($i_column);
        $stringBuffer.append_1($commonSeps.jf_COMMA);
        $stringBuffer.appendint_1($i_row);
        $stringBuffer.append_1($commonSeps.jf_PARENTHESIS_CLOSE);
        return $stringBuffer.toString_0();
    }
    method getId_0() {
        return $!jf_id;
    }
}


JR.register('org::allbinary::graphics::CellPosition', org::allbinary::graphics::CellPosition);

