# Generated Code Do Not Modify
# package org.allbinary.graphics
use v6.d;
need JR;
need java::lang::Object;
my $jci_CellPositionFactory;
my $jsf_CellPositionFactory__SINGLETON = Any;

class org::allbinary::graphics::CellPositionFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_NONE is rw = Any;
    has $.jf_cellPositionArray is rw = Any;
    has $.jf_columns is rw = 0;
    has $.jf_rows is rw = 0;

    submethod TWEAK() { $jci_CellPositionFactory or org::allbinary::graphics::CellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_CellPositionFactory;
        $jci_CellPositionFactory = True;
        $jsf_CellPositionFactory__SINGLETON = JR.c('org::allbinary::graphics::CellPositionFactory').new.jinit_CellPositionFactory_0();
    }
    method jsget_SINGLETON() is rw { $jci_CellPositionFactory or org::allbinary::graphics::CellPositionFactory.jclinit; $jsf_CellPositionFactory__SINGLETON }

    method initFields_CellPositionFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_NONE = JR.c('org::allbinary::graphics::CellPosition').new.jinit_CellPosition_4(JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1));
        $!jf_cellPositionArray = JR.newArray2(0, 0, Any);
        self;
    }
    method getInstance_0() {
        $jci_CellPositionFactory or org::allbinary::graphics::CellPositionFactory.jclinit;
        return $jsf_CellPositionFactory__SINGLETON;
    }
    method jinit_CellPositionFactory_0() {
        self.jinit_Object_0();
        self.initFields_CellPositionFactory();
        self;
    }
    method init_2($columns is copy, $rows is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1('Init: columns: ');
        $stringBuffer.appendint_1($columns);
        $stringBuffer.append_1(' rows: ');
        $stringBuffer.appendint_1($rows);
        $!jf_logUtil.putF_3($stringBuffer.toString_0(), self, $commonStrings.jf_INIT);
        $!jf_cellPositionArray = JR.newArray2($columns, $rows, Any);
        $!jf_columns = $columns;
        $!jf_rows = $rows;
        {
            my $column = 0;
            loop (; ($column < $columns); JR.inc('INT', $column, 1)) {
            {
                my $row = 0;
                loop (; ($row < $rows); JR.inc('INT', $row, 1)) {
                self.createInstance_2($column, $row);
            }
            }
        }
        }
    }
    method getInstanceColRow_2($i_column is copy, $i_row is copy) {
        {
            return $!jf_cellPositionArray[$i_column][$i_row];
            CATCH { default {
                my $jcaughtN68397 = JR.caught($_);
                if (JR.instanceOf($jcaughtN68397, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN68397;
            my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
            $!jf_logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('columns: ').appendint_1(self.getColumns_0()).append_1(' rows: ').appendint_1(self.getRows_0()).append_1(' col: ').appendint_1($i_column).append_1(' row: ').appendint_1($i_row).toString_0(), self, $commonStrings.jf_GET_INSTANCE, $e);
            return $!jf_NONE;
                } else {
                    JR.throw($jcaughtN68397);
                }
            } }
        }
    }
    method createInstance_2($i_column is copy, $i_row is copy) {
        my $cellPositionCanBeNull = $!jf_cellPositionArray[$i_column][$i_row];
        if ((!($cellPositionCanBeNull).defined)) {
            $cellPositionCanBeNull = JR.c('org::allbinary::graphics::CellPosition').new.jinit_CellPosition_4($i_column, $i_row, $!jf_columns, $!jf_rows);
            $!jf_cellPositionArray[$i_column][$i_row] = $cellPositionCanBeNull;
        }
        return $cellPositionCanBeNull;
    }
    method getColumns_0() {
        return $!jf_columns;
    }
    method getRows_0() {
        return $!jf_rows;
    }
}


JR.register('org::allbinary::graphics::CellPositionFactory', org::allbinary::graphics::CellPositionFactory);

