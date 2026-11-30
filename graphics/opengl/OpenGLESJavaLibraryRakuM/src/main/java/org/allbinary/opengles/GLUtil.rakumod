# Generated Code Do Not Modify
# package org.allbinary.opengles
use v6.d;
need JR;
need java::lang::Object;
my $jci_GLUtil;
my $jsf_GLUtil__instance = Any;

class org::allbinary::opengles::GLUtil is java::lang::Object {
    has $.jf_BYTES_PER_FLOAT is rw = 0;
    has $.jf_NULL_FLOAT_BUFFER is rw = Any;

    submethod TWEAK() { $jci_GLUtil or org::allbinary::opengles::GLUtil.jclinit; }

    method jclinit() {
        return if $jci_GLUtil;
        $jci_GLUtil = True;
        $jsf_GLUtil__instance = JR.c('org::allbinary::opengles::GLUtil').new.jinit_GLUtil_0();
    }
    method jsget_instance() is rw { $jci_GLUtil or org::allbinary::opengles::GLUtil.jclinit; $jsf_GLUtil__instance }

    method initFields_GLUtil() {
        $!jf_BYTES_PER_FLOAT = 4;
        $!jf_NULL_FLOAT_BUFFER = JR.c('java::nio::ByteBuffer').allocateDirect_1(0).asFloatBuffer_0();
        self;
    }

    method jinit_GLUtil_0() {
        self.jinit_Object_0();
        self.initFields_GLUtil();
        self;
    }
    method getInstance_0() {
        $jci_GLUtil or org::allbinary::opengles::GLUtil.jclinit;
        return $jsf_GLUtil__instance;
    }
    method makeFloatBuffer3_3($p_a is copy, $p_b is copy, $p_c is copy) {
        my $b = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(3 * $!jf_BYTES_PER_FLOAT));
        $b.order_1(JR.c('java::nio::ByteOrder').nativeOrder_0());
        my $buffer = $b.asFloatBuffer_0();
        $buffer.put_1($p_a);
        $buffer.put_1($p_b);
        $buffer.put_1($p_c);
        self.position_2($buffer, 0);
        return $buffer;
    }
    method makeFloatBuffer4_4($p_a is copy, $p_b is copy, $p_c is copy, $p_d is copy) {
        my $b = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.i32(4 * $!jf_BYTES_PER_FLOAT));
        $b.order_1(JR.c('java::nio::ByteOrder').nativeOrder_0());
        my $buffer = $b.asFloatBuffer_0();
        $buffer.put_1($p_a);
        $buffer.put_1($p_b);
        $buffer.put_1($p_c);
        $buffer.put_1($p_d);
        self.position_2($buffer, 0);
        return $buffer;
    }
    method makeFloatBuffer_1($byteBuffer is copy) {
        my $b = JR.c('java::nio::ByteBuffer').allocateDirect_1(JR.arith('MULTIPLY', $byteBuffer.limit_0(), $!jf_BYTES_PER_FLOAT));
        $b.order_1(JR.c('java::nio::ByteOrder').nativeOrder_0());
        my $buffer = $b.asFloatBuffer_0();
        my $unsigned = 0;
        my $v = 0e0;
        while ($byteBuffer.hasRemaining_0()) {
            $unsigned = ((JR.d2i($byteBuffer.get_0())) +& JR.i32(0xFF));
            $v = JR.f32(JR.ddiv((JR.f32($unsigned)), JR.f32(255.0e0)));
            $buffer.put_1($v);
        }
        self.position_2($buffer, 0);
        return $buffer;
    }
    method position_2($buffer is copy, $newPosition is copy) {
        return $buffer.position_1($newPosition);
    }
    method rotateUVs_4($uvs is copy, $angleDegrees is copy, $pivotU is copy, $pivotV is copy) {
        my $angleRad = JR.c('java::lang::Math').toRadians_1(JR.d($angleDegrees));
        my $cosA = JR.c('java::lang::Math').cos_1($angleRad);
        my $sinA = JR.c('java::lang::Math').sin_1($angleRad);
        {
            my $i = 0;
            loop (; ($i < $uvs.elems); $i = JR.i32($i + 2)) {
            my $u = $uvs[$i];
            my $v = $uvs[JR.i32($i + 1)];
            my $du = JR.f32($u - $pivotU);
            my $dv = JR.f32($v - $pivotV);
            my $ru = JR.f32(JR.f32((((JR.d($du) * $cosA) - (JR.d($dv) * $sinA)))) + $pivotU);
            my $rv = JR.f32(JR.f32((((JR.d($du) * $sinA) + (JR.d($dv) * $cosA)))) + $pivotV);
            $uvs[$i] = $ru;
            $uvs[JR.i32($i + 1)] = $rv;
        }
        }
    }
}


JR.register('org::allbinary::opengles::GLUtil', org::allbinary::opengles::GLUtil);

