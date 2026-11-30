# Generated Code Do Not Modify
# package org.allbinary.media.graphics.geography.pathfinding
use v6.d;
need JR;
need java::lang::Object;
need org::allbinary::media::graphics::geography::pathfinding::PathGeneratorInterface;
my $jci_StaticPathGenerator;

class org::allbinary::media::graphics::geography::pathfinding::StaticPathGenerator is java::lang::Object does org::allbinary::media::graphics::geography::pathfinding::PathGeneratorInterface {
    has $.jf_logUtil is rw = Any;
    has $.jf_basicArrayListUtil is rw = Any;

    submethod TWEAK() { $jci_StaticPathGenerator or org::allbinary::media::graphics::geography::pathfinding::StaticPathGenerator.jclinit; }

    method jclinit() {
        return if $jci_StaticPathGenerator;
        $jci_StaticPathGenerator = True;
    }

    method initFields_StaticPathGenerator() {
        $!jf_logUtil = JR.c('org::allbinary::logic::communication::log::LogUtil').getInstance_0();
        $!jf_basicArrayListUtil = JR.c('org::allbinary::util::BasicArrayListUtil').getInstance_0();
        self;
    }
    method jinit_StaticPathGenerator_0() {
        self.jinit_Object_0();
        self.initFields_StaticPathGenerator();
        JR.c('org::allbinary::logic::communication::log::PreLogUtil').put_3('Using Static Path Finding', self, JR.c('org::allbinary::string::CommonStrings').getInstance_0().jf_CONSTRUCTOR);
        self;
    }
    method init_2($geographicMapInterface is copy, $totalPaths is copy) {
    }
    method getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2($geographicMapCellPositionFactory is copy, $pathList is copy) {
        my $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
        my $size = $pathList.size_0();
        my $basicGeographicMapCellPosition = Any;
        my $geographicMapCellPosition = Any;
        {
            my $index = 0;
            loop (; ($index < $size); JR.inc('INT', $index, 1)) {
            $basicGeographicMapCellPosition = $pathList.get_1($index);
            $geographicMapCellPosition = $geographicMapCellPositionFactory.getAt_2($basicGeographicMapCellPosition.getColumn_0(), $basicGeographicMapCellPosition.getRow_0());
            $list.add_1($geographicMapCellPosition);
        }
        }
        return $list;
    }
    method createList_4($geographicMapInterface is copy, $geographicMapCellHistory is copy, $pathFindingInfo is copy, $totalPaths is copy) {
        my $commonStrings = JR.c('org::allbinary::string::CommonStrings').getInstance_0();
        {
            my $pathCacheFactory = JR.c('org::allbinary::media::graphics::geography::pathfinding::PathCacheFactory').getInstance_0();
            my $mapIdInteger = $geographicMapInterface.getAllBinaryTiledLayer_0().getDataId_0();
            my $list = $pathCacheFactory.getOrCreate_1($mapIdInteger);
            if ((JR.same($list, $!jf_basicArrayListUtil.getImmutableInstance_0()))) {
                $list = JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                my $smallIntegerSingletonFactory = JR.c('org::allbinary::logic::math::SmallIntegerSingletonFactory').getInstance_0();
                my $geographicMapCellPositionFactory = $geographicMapInterface.getGeographicMapCellPositionFactory_0();
                my $id = JR.i32(JR.c('org::allbinary::media::graphics::geography::map::PathData').getInstance_0().jf_OFFSET + $mapIdInteger.intValue_0());
                my $basicList = $pathCacheFactory.getOrCreate_1($smallIntegerSingletonFactory.getAt_1($id));
                my $size = $basicList.size_0();
                my $pathList = Any;
                {
                    my $index = 0;
                    loop (; ($index < $size); JR.inc('INT', $index, 1)) {
                    $pathList = self.getGeographicMapCellPositionListFromBasicGeographicMapCellPositionList_2($geographicMapCellPositionFactory, $basicList.get_1($index));
                    $list.add_1($pathList);
                }
                }
                $pathCacheFactory.add_2($mapIdInteger, $list);
                $pathCacheFactory.remove_1($smallIntegerSingletonFactory.getAt_1($id));
            }
            $!jf_logUtil.putF_3(JR.c('org::allbinary::logic::string::StringMaker').new.jinit_StringMaker_0().append_1('Using Cached Path(s): ').append_1(JR.c('org::allbinary::logic::string::StringUtil').getInstance_0().toString_1($list)).toString_0(), self, $commonStrings.jf_GET_INSTANCE);
            return $list;
            CATCH { default {
                my $jcaughtN71991 = JR.caught($_);
                if (JR.instanceOf($jcaughtN71991, JR.c('java::lang::Exception'))) {
                    my $e = $jcaughtN71991;
            $!jf_logUtil.put_4($commonStrings.jf_EXCEPTION, self, $commonStrings.jf_GET_INSTANCE, $e);
            return JR.c('org::allbinary::util::BasicArrayListD').new.jinit_BasicArrayListD_0();
                } else {
                    JR.throw($jcaughtN71991);
                }
            } }
        }
    }
}


JR.register('org::allbinary::media::graphics::geography::pathfinding::StaticPathGenerator', org::allbinary::media::graphics::geography::pathfinding::StaticPathGenerator);

