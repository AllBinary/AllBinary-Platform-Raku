# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.map
use v6.d;
need JR;
need java::lang::Object;
my $jci_BasicGeographicMapCellPositionFactory;

class org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory is java::lang::Object {
    has $.jf_logUtil is rw = Any;
    has $.jf_geographicMapCellPositionArray is rw = Any;
    has $.jf_geographicMapInterface is rw = Any;
    has $.jf_geographicMapCellPositionFactoryInterface is rw = Any;
    has $.jf_columns is rw = 0;
    has $.jf_rows is rw = 0;
    has $.jf_tiledLayer is rw = Any;

    submethod TWEAK() { $jci_BasicGeographicMapCellPositionFactory or org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory.jclinit; }

    method jclinit() {
        return if $jci_BasicGeographicMapCellPositionFactory;
        $jci_BasicGeographicMapCellPositionFactory = True;
    }

    method initFields_BasicGeographicMapCellPositionFactory() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        self;
    }
    method jinit_BasicGeographicMapCellPositionFactory_1($geographicMapInterface is copy) {
        self.jinit_Object_0();
        self.initFields_BasicGeographicMapCellPositionFactory();
        $!jf_geographicMapInterface = $geographicMapInterface;
        $!jf_geographicMapCellPositionFactoryInterface = $!jf_geographicMapInterface.getGeographicMapCellPositionFactoryInterface_0();
        $!jf_tiledLayer = $!jf_geographicMapInterface.getAllBinaryTiledLayer_0();
        $!jf_columns = $!jf_tiledLayer.getColumns_0();
        $!jf_rows = $!jf_tiledLayer.getRows_0();
        $!jf_geographicMapCellPositionArray = JR.newArray2($!jf_rows, $!jf_columns, Any);
        self.init_0();
        self;
    }
    method init_0() {
        my $tiledLayer = $!jf_tiledLayer;
        my $columns = self.getColumns_0();
        my $rows = self.getRows_0();
        my $width = $tiledLayer.getCellWidth_0();
        my $height = $tiledLayer.getCellHeight_0();
        {
            my $column = 0;
            loop (; ($column < $columns); JR.inc('INT', $column, 1)) {
            {
                my $row = 0;
                loop (; ($row < $rows); JR.inc('INT', $row, 1)) {
                self.createInstance_4($column, $row, $width, $height);
            }
            }
        }
        }
    }
    method visit_1($geographicMapCelPositionFactoryInitVisitorInterface is copy) {
        my $tiledLayer = $!jf_tiledLayer;
        my $columns = self.getColumns_0();
        my $rows = self.getRows_0();
        {
            my $cellPosition = Any;
            {
                my $column = 0;
                loop (; ($column < $columns); JR.inc('INT', $column, 1)) {
                {
                    my $row = 0;
                    loop (; ($row < $rows); JR.inc('INT', $row, 1)) {
                    $cellPosition = self.getAt_2($column, $row);
                    $geographicMapCelPositionFactoryInitVisitorInterface.visit_2($tiledLayer, $cellPosition);
                }
                }
            }
            }
            CATCH { default {
                my $jcaughtN70935 = JR.caught($_);
                if (JR.instanceOf($jcaughtN70935, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN70935;
            my $commonSeps = JR.c('org::allbinary::string::CommonSeps').getInstance_0();
            $!jf_logUtil.put_4(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1($commonSeps.jf_BRACKET_OPEN).appendint_1($rows).append_1($commonSeps.jf_BRACKET_CLOSE).append_1($commonSeps.jf_BRACKET_OPEN).appendint_1($columns).append_1($commonSeps.jf_BRACKET_CLOSE).toString_0(), self, 'visit', $e);
            JR.throw($e);
                } else {
                    JR.throw($jcaughtN70935);
                }
            } }
        }
    }
    method getAt_2($i_column is copy, $i_row is copy) {
        return $!jf_geographicMapCellPositionArray[$i_row][$i_column];
    }
    method getInstance_1($anotherMapGeographicMapCellPosition is copy) {
        return self.getAt_2($anotherMapGeographicMapCellPosition.getColumn_0(), $anotherMapGeographicMapCellPosition.getRow_0());
    }
    method createInstance_4($i_column is copy, $i_row is copy, $width is copy, $height is copy) {
        my $cellPositionCanBeNull = $!jf_geographicMapCellPositionArray[$i_row][$i_column];
        if ((!($cellPositionCanBeNull).defined)) {
            $cellPositionCanBeNull = $!jf_geographicMapCellPositionFactoryInterface.getInstance_7($!jf_geographicMapInterface, $i_column, $i_row, $!jf_columns, $!jf_rows, $width, $height);
            $!jf_geographicMapCellPositionArray[$i_row][$i_column] = $cellPositionCanBeNull;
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


JR.register('org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory', org::allbinary::media::graphics::geography::map::BasicGeographicMapCellPositionFactory);

