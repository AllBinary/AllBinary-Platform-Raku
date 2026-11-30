# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
my $jci_PathFindingNode;

class org::allbinary::media::graphics::geography::pathfinding::PathFindingNode is java::lang::Object {
    has $.jf_parent is rw = Any;
    has $.jf_geographicMapCellPosition is rw = Any;

    submethod TWEAK() { $jci_PathFindingNode or org::allbinary::media::graphics::geography::pathfinding::PathFindingNode.jclinit; }

    method jclinit() {
        return if $jci_PathFindingNode;
        $jci_PathFindingNode = True;
    }

    method initFields_PathFindingNode() {
        $!jf_parent = JR.c('org::allbinary::logic::NullUtil').getInstance_0().jf_NULL_OBJECT;
        $!jf_geographicMapCellPosition = JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION;
        self;
    }
    method jinit_PathFindingNode_2($parent is copy, $geographicMapCellPosition is copy) {
        self.jinit_Object_0();
        self.initFields_PathFindingNode();
        $!jf_parent = $parent;
        self.setGeographicMapCellPositionP_1($geographicMapCellPosition);
        if ((JR.same($!jf_geographicMapCellPosition, JR.c('org::allbinary::media::graphics::geography::map::SimpleGeographicMapCellPositionFactory').jsget_NULL_GEOGRAPHIC_MAP_CELL_POSITION))) {
            JR.throw(JR.c('java::lang::Exception').new.jinit_Exception_1('No GeographicMapCellPosition'));
        }
        self;
    }
    method getParentP_0() {
        return $!jf_parent;
    }
    method setGeographicMapCellPositionP_1($geographicMapCellPosition is copy) {
        $!jf_geographicMapCellPosition = $geographicMapCellPosition;
    }
    method toString_0() {
        my $stringBuffer = JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0();
        $stringBuffer.append_1(JR.getClass(self).getName_0());
        $stringBuffer.append_1(JR.c('org::allbinary::string::CommonLabels').getInstance_0().jf_COLON_SEP);
        $stringBuffer.append_1(' Path: ');
        $stringBuffer.append_1($!jf_geographicMapCellPosition.toString_0());
        my $pathFindingNode = self.getParentP_0();
        while ((($pathFindingNode).defined)) {
            $stringBuffer.append_1($pathFindingNode.jf_geographicMapCellPosition.toString_0());
            $stringBuffer.append_1(JR.c('org::allbinary::string::CommonSeps').getInstance_0().jf_SPACE);
            $pathFindingNode = $pathFindingNode.getParentP_0();
        }
        return $stringBuffer.toString_0();
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::PathFindingNode', org::allbinary::media::graphics::geography::pathfinding::PathFindingNode);

