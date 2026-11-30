# Generated Code Do Not Modify
# package javax.microedition.khronos.opengles
use v6.d;
need JR;
need java::lang::Object;
need javax::microedition::khronos::opengles::GL;
my $jci_GL10;
my $jsf_GL10__GL_ADD = 260;
my $jsf_GL10__GL_ALIASED_LINE_WIDTH_RANGE = 33902;
my $jsf_GL10__GL_ALIASED_POINT_SIZE_RANGE = 33901;
my $jsf_GL10__GL_ALPHA = 6406;
my $jsf_GL10__GL_ALPHA_BITS = 3413;
my $jsf_GL10__GL_ALPHA_TEST = 3008;
my $jsf_GL10__GL_ALWAYS = 519;
my $jsf_GL10__GL_AMBIENT = 4608;
my $jsf_GL10__GL_AMBIENT_AND_DIFFUSE = 5634;
my $jsf_GL10__GL_AND = 5377;
my $jsf_GL10__GL_AND_INVERTED = 5380;
my $jsf_GL10__GL_AND_REVERSE = 5378;
my $jsf_GL10__GL_BACK = 1029;
my $jsf_GL10__GL_BLEND = 3042;
my $jsf_GL10__GL_BLUE_BITS = 3412;
my $jsf_GL10__GL_BYTE = 5120;
my $jsf_GL10__GL_CCW = 2305;
my $jsf_GL10__GL_CLAMP_TO_EDGE = 33071;
my $jsf_GL10__GL_CLEAR = 5376;
my $jsf_GL10__GL_COLOR_ARRAY = 32886;
my $jsf_GL10__GL_COLOR_BUFFER_BIT = 16384;
my $jsf_GL10__GL_COLOR_LOGIC_OP = 3058;
my $jsf_GL10__GL_COLOR_MATERIAL = 2903;
my $jsf_GL10__GL_COMPRESSED_TEXTURE_FORMATS = 34467;
my $jsf_GL10__GL_CONSTANT_ATTENUATION = 4615;
my $jsf_GL10__GL_COPY = 5379;
my $jsf_GL10__GL_COPY_INVERTED = 5388;
my $jsf_GL10__GL_CULL_FACE = 2884;
my $jsf_GL10__GL_CW = 2304;
my $jsf_GL10__GL_DECAL = 8449;
my $jsf_GL10__GL_DECR = 7683;
my $jsf_GL10__GL_DEPTH_BITS = 3414;
my $jsf_GL10__GL_DEPTH_BUFFER_BIT = 256;
my $jsf_GL10__GL_DEPTH_TEST = 2929;
my $jsf_GL10__GL_DIFFUSE = 4609;
my $jsf_GL10__GL_DITHER = 3024;
my $jsf_GL10__GL_DONT_CARE = 4352;
my $jsf_GL10__GL_DST_ALPHA = 772;
my $jsf_GL10__GL_DST_COLOR = 774;
my $jsf_GL10__GL_EMISSION = 5632;
my $jsf_GL10__GL_EQUAL = 514;
my $jsf_GL10__GL_EQUIV = 5385;
my $jsf_GL10__GL_EXP = 2048;
my $jsf_GL10__GL_EXP2 = 2049;
my $jsf_GL10__GL_EXTENSIONS = 7939;
my $jsf_GL10__GL_FALSE = 0;
my $jsf_GL10__GL_FASTEST = 4353;
my $jsf_GL10__GL_FIXED = 5132;
my $jsf_GL10__GL_FLAT = 7424;
my $jsf_GL10__GL_FLOAT = 5126;
my $jsf_GL10__GL_FOG = 2912;
my $jsf_GL10__GL_FOG_COLOR = 2918;
my $jsf_GL10__GL_FOG_DENSITY = 2914;
my $jsf_GL10__GL_FOG_END = 2916;
my $jsf_GL10__GL_FOG_HINT = 3156;
my $jsf_GL10__GL_FOG_MODE = 2917;
my $jsf_GL10__GL_FOG_START = 2915;
my $jsf_GL10__GL_FRONT = 1028;
my $jsf_GL10__GL_FRONT_AND_BACK = 1032;
my $jsf_GL10__GL_GEQUAL = 518;
my $jsf_GL10__GL_GREATER = 516;
my $jsf_GL10__GL_GREEN_BITS = 3411;
my $jsf_GL10__GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES = 35739;
my $jsf_GL10__GL_IMPLEMENTATION_COLOR_READ_TYPE_OES = 35738;
my $jsf_GL10__GL_INCR = 7682;
my $jsf_GL10__GL_INVALID_ENUM = 1280;
my $jsf_GL10__GL_INVALID_OPERATION = 1282;
my $jsf_GL10__GL_INVALID_VALUE = 1281;
my $jsf_GL10__GL_INVERT = 5386;
my $jsf_GL10__GL_KEEP = 7680;
my $jsf_GL10__GL_LEQUAL = 515;
my $jsf_GL10__GL_LESS = 513;
my $jsf_GL10__GL_LIGHT_MODEL_AMBIENT = 2899;
my $jsf_GL10__GL_LIGHT_MODEL_TWO_SIDE = 2898;
my $jsf_GL10__GL_LIGHT0 = 16384;
my $jsf_GL10__GL_LIGHT1 = 16385;
my $jsf_GL10__GL_LIGHT2 = 16386;
my $jsf_GL10__GL_LIGHT3 = 16387;
my $jsf_GL10__GL_LIGHT4 = 16388;
my $jsf_GL10__GL_LIGHT5 = 16389;
my $jsf_GL10__GL_LIGHT6 = 16390;
my $jsf_GL10__GL_LIGHT7 = 16391;
my $jsf_GL10__GL_LIGHTING = 2896;
my $jsf_GL10__GL_LINE_LOOP = 2;
my $jsf_GL10__GL_LINE_SMOOTH = 2848;
my $jsf_GL10__GL_LINE_SMOOTH_HINT = 3154;
my $jsf_GL10__GL_LINE_STRIP = 3;
my $jsf_GL10__GL_LINEAR = 9729;
my $jsf_GL10__GL_LINEAR_ATTENUATION = 4616;
my $jsf_GL10__GL_LINEAR_MIPMAP_LINEAR = 9987;
my $jsf_GL10__GL_LINEAR_MIPMAP_NEAREST = 9985;
my $jsf_GL10__GL_LINES = 1;
my $jsf_GL10__GL_LUMINANCE = 6409;
my $jsf_GL10__GL_LUMINANCE_ALPHA = 6410;
my $jsf_GL10__GL_MAX_ELEMENTS_INDICES = 33001;
my $jsf_GL10__GL_MAX_ELEMENTS_VERTICES = 33000;
my $jsf_GL10__GL_MAX_LIGHTS = 3377;
my $jsf_GL10__GL_MAX_MODELVIEW_STACK_DEPTH = 3382;
my $jsf_GL10__GL_MAX_PROJECTION_STACK_DEPTH = 3384;
my $jsf_GL10__GL_MAX_TEXTURE_SIZE = 3379;
my $jsf_GL10__GL_MAX_TEXTURE_STACK_DEPTH = 3385;
my $jsf_GL10__GL_MAX_TEXTURE_UNITS = 34018;
my $jsf_GL10__GL_MAX_VIEWPORT_DIMS = 3386;
my $jsf_GL10__GL_MODELVIEW = 5888;
my $jsf_GL10__GL_MODULATE = 8448;
my $jsf_GL10__GL_MULTISAMPLE = 32925;
my $jsf_GL10__GL_NAND = 5390;
my $jsf_GL10__GL_NEAREST = 9728;
my $jsf_GL10__GL_NEAREST_MIPMAP_LINEAR = 9986;
my $jsf_GL10__GL_NEAREST_MIPMAP_NEAREST = 9984;
my $jsf_GL10__GL_NEVER = 512;
my $jsf_GL10__GL_NICEST = 4354;
my $jsf_GL10__GL_NO_ERROR = 0;
my $jsf_GL10__GL_NOOP = 5381;
my $jsf_GL10__GL_NOR = 5384;
my $jsf_GL10__GL_NORMAL_ARRAY = 32885;
my $jsf_GL10__GL_NORMALIZE = 2977;
my $jsf_GL10__GL_NOTEQUAL = 517;
my $jsf_GL10__GL_NUM_COMPRESSED_TEXTURE_FORMATS = 34466;
my $jsf_GL10__GL_ONE = 1;
my $jsf_GL10__GL_ONE_MINUS_DST_ALPHA = 773;
my $jsf_GL10__GL_ONE_MINUS_DST_COLOR = 775;
my $jsf_GL10__GL_ONE_MINUS_SRC_ALPHA = 771;
my $jsf_GL10__GL_ONE_MINUS_SRC_COLOR = 769;
my $jsf_GL10__GL_OR = 5383;
my $jsf_GL10__GL_OR_INVERTED = 5389;
my $jsf_GL10__GL_OR_REVERSE = 5387;
my $jsf_GL10__GL_OUT_OF_MEMORY = 1285;
my $jsf_GL10__GL_PACK_ALIGNMENT = 3333;
my $jsf_GL10__GL_PALETTE4_R5_G6_B5_OES = 35730;
my $jsf_GL10__GL_PALETTE4_RGB5_A1_OES = 35732;
my $jsf_GL10__GL_PALETTE4_RGB8_OES = 35728;
my $jsf_GL10__GL_PALETTE4_RGBA4_OES = 35731;
my $jsf_GL10__GL_PALETTE4_RGBA8_OES = 35729;
my $jsf_GL10__GL_PALETTE8_R5_G6_B5_OES = 35735;
my $jsf_GL10__GL_PALETTE8_RGB5_A1_OES = 35737;
my $jsf_GL10__GL_PALETTE8_RGB8_OES = 35733;
my $jsf_GL10__GL_PALETTE8_RGBA4_OES = 35736;
my $jsf_GL10__GL_PALETTE8_RGBA8_OES = 35734;
my $jsf_GL10__GL_PERSPECTIVE_CORRECTION_HINT = 3152;
my $jsf_GL10__GL_POINT_SMOOTH = 2832;
my $jsf_GL10__GL_POINT_SMOOTH_HINT = 3153;
my $jsf_GL10__GL_POINTS = 0;
my $jsf_GL10__GL_POINT_FADE_THRESHOLD_SIZE = 33064;
my $jsf_GL10__GL_POINT_SIZE = 2833;
my $jsf_GL10__GL_POLYGON_OFFSET_FILL = 32823;
my $jsf_GL10__GL_POLYGON_SMOOTH_HINT = 3155;
my $jsf_GL10__GL_POSITION = 4611;
my $jsf_GL10__GL_PROJECTION = 5889;
my $jsf_GL10__GL_QUADRATIC_ATTENUATION = 4617;
my $jsf_GL10__GL_RED_BITS = 3410;
my $jsf_GL10__GL_RENDERER = 7937;
my $jsf_GL10__GL_REPEAT = 10497;
my $jsf_GL10__GL_REPLACE = 7681;
my $jsf_GL10__GL_RESCALE_NORMAL = 32826;
my $jsf_GL10__GL_RGB = 6407;
my $jsf_GL10__GL_RGBA = 6408;
my $jsf_GL10__GL_SAMPLE_ALPHA_TO_COVERAGE = 32926;
my $jsf_GL10__GL_SAMPLE_ALPHA_TO_ONE = 32927;
my $jsf_GL10__GL_SAMPLE_COVERAGE = 32928;
my $jsf_GL10__GL_SCISSOR_TEST = 3089;
my $jsf_GL10__GL_SET = 5391;
my $jsf_GL10__GL_SHININESS = 5633;
my $jsf_GL10__GL_SHORT = 5122;
my $jsf_GL10__GL_SMOOTH = 7425;
my $jsf_GL10__GL_SMOOTH_LINE_WIDTH_RANGE = 2850;
my $jsf_GL10__GL_SMOOTH_POINT_SIZE_RANGE = 2834;
my $jsf_GL10__GL_SPECULAR = 4610;
my $jsf_GL10__GL_SPOT_CUTOFF = 4614;
my $jsf_GL10__GL_SPOT_DIRECTION = 4612;
my $jsf_GL10__GL_SPOT_EXPONENT = 4613;
my $jsf_GL10__GL_SRC_ALPHA = 770;
my $jsf_GL10__GL_SRC_ALPHA_SATURATE = 776;
my $jsf_GL10__GL_SRC_COLOR = 768;
my $jsf_GL10__GL_STACK_OVERFLOW = 1283;
my $jsf_GL10__GL_STACK_UNDERFLOW = 1284;
my $jsf_GL10__GL_STENCIL_BITS = 3415;
my $jsf_GL10__GL_STENCIL_BUFFER_BIT = 1024;
my $jsf_GL10__GL_STENCIL_TEST = 2960;
my $jsf_GL10__GL_SUBPIXEL_BITS = 3408;
my $jsf_GL10__GL_TEXTURE = 5890;
my $jsf_GL10__GL_TEXTURE_2D = 3553;
my $jsf_GL10__GL_TEXTURE_COORD_ARRAY = 32888;
my $jsf_GL10__GL_TEXTURE_ENV = 8960;
my $jsf_GL10__GL_TEXTURE_ENV_COLOR = 8705;
my $jsf_GL10__GL_TEXTURE_ENV_MODE = 8704;
my $jsf_GL10__GL_TEXTURE_MAG_FILTER = 10240;
my $jsf_GL10__GL_TEXTURE_MIN_FILTER = 10241;
my $jsf_GL10__GL_TEXTURE_WRAP_S = 10242;
my $jsf_GL10__GL_TEXTURE_WRAP_T = 10243;
my $jsf_GL10__GL_TEXTURE0 = 33984;
my $jsf_GL10__GL_TEXTURE1 = 33985;
my $jsf_GL10__GL_TEXTURE2 = 33986;
my $jsf_GL10__GL_TEXTURE3 = 33987;
my $jsf_GL10__GL_TEXTURE4 = 33988;
my $jsf_GL10__GL_TEXTURE5 = 33989;
my $jsf_GL10__GL_TEXTURE6 = 33990;
my $jsf_GL10__GL_TEXTURE7 = 33991;
my $jsf_GL10__GL_TEXTURE8 = 33992;
my $jsf_GL10__GL_TEXTURE9 = 33993;
my $jsf_GL10__GL_TEXTURE10 = 33994;
my $jsf_GL10__GL_TEXTURE11 = 33995;
my $jsf_GL10__GL_TEXTURE12 = 33996;
my $jsf_GL10__GL_TEXTURE13 = 33997;
my $jsf_GL10__GL_TEXTURE14 = 33998;
my $jsf_GL10__GL_TEXTURE15 = 33999;
my $jsf_GL10__GL_TEXTURE16 = 34000;
my $jsf_GL10__GL_TEXTURE17 = 34001;
my $jsf_GL10__GL_TEXTURE18 = 34002;
my $jsf_GL10__GL_TEXTURE19 = 34003;
my $jsf_GL10__GL_TEXTURE20 = 34004;
my $jsf_GL10__GL_TEXTURE21 = 34005;
my $jsf_GL10__GL_TEXTURE22 = 34006;
my $jsf_GL10__GL_TEXTURE23 = 34007;
my $jsf_GL10__GL_TEXTURE24 = 34008;
my $jsf_GL10__GL_TEXTURE25 = 34009;
my $jsf_GL10__GL_TEXTURE26 = 34010;
my $jsf_GL10__GL_TEXTURE27 = 34011;
my $jsf_GL10__GL_TEXTURE28 = 34012;
my $jsf_GL10__GL_TEXTURE29 = 34013;
my $jsf_GL10__GL_TEXTURE30 = 34014;
my $jsf_GL10__GL_TEXTURE31 = 34015;
my $jsf_GL10__GL_TRIANGLE_FAN = 6;
my $jsf_GL10__GL_TRIANGLE_STRIP = 5;
my $jsf_GL10__GL_TRIANGLES = 4;
my $jsf_GL10__GL_TRUE = 1;
my $jsf_GL10__GL_UNPACK_ALIGNMENT = 3317;
my $jsf_GL10__GL_UNSIGNED_BYTE = 5121;
my $jsf_GL10__GL_UNSIGNED_SHORT = 5123;
my $jsf_GL10__GL_UNSIGNED_SHORT_4_4_4_4 = 32819;
my $jsf_GL10__GL_UNSIGNED_SHORT_5_5_5_1 = 32820;
my $jsf_GL10__GL_UNSIGNED_SHORT_5_6_5 = 33635;
my $jsf_GL10__GL_VENDOR = 7936;
my $jsf_GL10__GL_VERSION = 7938;
my $jsf_GL10__GL_VERTEX_ARRAY = 32884;
my $jsf_GL10__GL_XOR = 5382;
my $jsf_GL10__GL_ZERO = 0;

role javax::microedition::khronos::opengles::GL10 does javax::microedition::khronos::opengles::GL {
}

class javax::microedition::khronos::opengles::GL10_jstatics is java::lang::Object {

    method jclinit() {
        return if $jci_GL10;
        $jci_GL10 = True;
    }
    method jsget_GL_ADD() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ADD }
    method jsget_GL_ALIASED_LINE_WIDTH_RANGE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ALIASED_LINE_WIDTH_RANGE }
    method jsget_GL_ALIASED_POINT_SIZE_RANGE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ALIASED_POINT_SIZE_RANGE }
    method jsget_GL_ALPHA() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ALPHA }
    method jsget_GL_ALPHA_BITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ALPHA_BITS }
    method jsget_GL_ALPHA_TEST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ALPHA_TEST }
    method jsget_GL_ALWAYS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ALWAYS }
    method jsget_GL_AMBIENT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_AMBIENT }
    method jsget_GL_AMBIENT_AND_DIFFUSE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_AMBIENT_AND_DIFFUSE }
    method jsget_GL_AND() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_AND }
    method jsget_GL_AND_INVERTED() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_AND_INVERTED }
    method jsget_GL_AND_REVERSE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_AND_REVERSE }
    method jsget_GL_BACK() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_BACK }
    method jsget_GL_BLEND() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_BLEND }
    method jsget_GL_BLUE_BITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_BLUE_BITS }
    method jsget_GL_BYTE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_BYTE }
    method jsget_GL_CCW() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_CCW }
    method jsget_GL_CLAMP_TO_EDGE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_CLAMP_TO_EDGE }
    method jsget_GL_CLEAR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_CLEAR }
    method jsget_GL_COLOR_ARRAY() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_COLOR_ARRAY }
    method jsget_GL_COLOR_BUFFER_BIT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_COLOR_BUFFER_BIT }
    method jsget_GL_COLOR_LOGIC_OP() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_COLOR_LOGIC_OP }
    method jsget_GL_COLOR_MATERIAL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_COLOR_MATERIAL }
    method jsget_GL_COMPRESSED_TEXTURE_FORMATS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_COMPRESSED_TEXTURE_FORMATS }
    method jsget_GL_CONSTANT_ATTENUATION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_CONSTANT_ATTENUATION }
    method jsget_GL_COPY() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_COPY }
    method jsget_GL_COPY_INVERTED() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_COPY_INVERTED }
    method jsget_GL_CULL_FACE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_CULL_FACE }
    method jsget_GL_CW() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_CW }
    method jsget_GL_DECAL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DECAL }
    method jsget_GL_DECR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DECR }
    method jsget_GL_DEPTH_BITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DEPTH_BITS }
    method jsget_GL_DEPTH_BUFFER_BIT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DEPTH_BUFFER_BIT }
    method jsget_GL_DEPTH_TEST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DEPTH_TEST }
    method jsget_GL_DIFFUSE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DIFFUSE }
    method jsget_GL_DITHER() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DITHER }
    method jsget_GL_DONT_CARE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DONT_CARE }
    method jsget_GL_DST_ALPHA() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DST_ALPHA }
    method jsget_GL_DST_COLOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_DST_COLOR }
    method jsget_GL_EMISSION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_EMISSION }
    method jsget_GL_EQUAL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_EQUAL }
    method jsget_GL_EQUIV() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_EQUIV }
    method jsget_GL_EXP() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_EXP }
    method jsget_GL_EXP2() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_EXP2 }
    method jsget_GL_EXTENSIONS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_EXTENSIONS }
    method jsget_GL_FALSE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FALSE }
    method jsget_GL_FASTEST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FASTEST }
    method jsget_GL_FIXED() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FIXED }
    method jsget_GL_FLAT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FLAT }
    method jsget_GL_FLOAT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FLOAT }
    method jsget_GL_FOG() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FOG }
    method jsget_GL_FOG_COLOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FOG_COLOR }
    method jsget_GL_FOG_DENSITY() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FOG_DENSITY }
    method jsget_GL_FOG_END() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FOG_END }
    method jsget_GL_FOG_HINT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FOG_HINT }
    method jsget_GL_FOG_MODE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FOG_MODE }
    method jsget_GL_FOG_START() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FOG_START }
    method jsget_GL_FRONT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FRONT }
    method jsget_GL_FRONT_AND_BACK() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_FRONT_AND_BACK }
    method jsget_GL_GEQUAL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_GEQUAL }
    method jsget_GL_GREATER() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_GREATER }
    method jsget_GL_GREEN_BITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_GREEN_BITS }
    method jsget_GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_IMPLEMENTATION_COLOR_READ_FORMAT_OES }
    method jsget_GL_IMPLEMENTATION_COLOR_READ_TYPE_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_IMPLEMENTATION_COLOR_READ_TYPE_OES }
    method jsget_GL_INCR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_INCR }
    method jsget_GL_INVALID_ENUM() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_INVALID_ENUM }
    method jsget_GL_INVALID_OPERATION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_INVALID_OPERATION }
    method jsget_GL_INVALID_VALUE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_INVALID_VALUE }
    method jsget_GL_INVERT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_INVERT }
    method jsget_GL_KEEP() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_KEEP }
    method jsget_GL_LEQUAL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LEQUAL }
    method jsget_GL_LESS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LESS }
    method jsget_GL_LIGHT_MODEL_AMBIENT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT_MODEL_AMBIENT }
    method jsget_GL_LIGHT_MODEL_TWO_SIDE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT_MODEL_TWO_SIDE }
    method jsget_GL_LIGHT0() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT0 }
    method jsget_GL_LIGHT1() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT1 }
    method jsget_GL_LIGHT2() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT2 }
    method jsget_GL_LIGHT3() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT3 }
    method jsget_GL_LIGHT4() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT4 }
    method jsget_GL_LIGHT5() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT5 }
    method jsget_GL_LIGHT6() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT6 }
    method jsget_GL_LIGHT7() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHT7 }
    method jsget_GL_LIGHTING() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LIGHTING }
    method jsget_GL_LINE_LOOP() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINE_LOOP }
    method jsget_GL_LINE_SMOOTH() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINE_SMOOTH }
    method jsget_GL_LINE_SMOOTH_HINT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINE_SMOOTH_HINT }
    method jsget_GL_LINE_STRIP() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINE_STRIP }
    method jsget_GL_LINEAR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINEAR }
    method jsget_GL_LINEAR_ATTENUATION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINEAR_ATTENUATION }
    method jsget_GL_LINEAR_MIPMAP_LINEAR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINEAR_MIPMAP_LINEAR }
    method jsget_GL_LINEAR_MIPMAP_NEAREST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINEAR_MIPMAP_NEAREST }
    method jsget_GL_LINES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LINES }
    method jsget_GL_LUMINANCE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LUMINANCE }
    method jsget_GL_LUMINANCE_ALPHA() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_LUMINANCE_ALPHA }
    method jsget_GL_MAX_ELEMENTS_INDICES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_ELEMENTS_INDICES }
    method jsget_GL_MAX_ELEMENTS_VERTICES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_ELEMENTS_VERTICES }
    method jsget_GL_MAX_LIGHTS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_LIGHTS }
    method jsget_GL_MAX_MODELVIEW_STACK_DEPTH() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_MODELVIEW_STACK_DEPTH }
    method jsget_GL_MAX_PROJECTION_STACK_DEPTH() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_PROJECTION_STACK_DEPTH }
    method jsget_GL_MAX_TEXTURE_SIZE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_TEXTURE_SIZE }
    method jsget_GL_MAX_TEXTURE_STACK_DEPTH() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_TEXTURE_STACK_DEPTH }
    method jsget_GL_MAX_TEXTURE_UNITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_TEXTURE_UNITS }
    method jsget_GL_MAX_VIEWPORT_DIMS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MAX_VIEWPORT_DIMS }
    method jsget_GL_MODELVIEW() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MODELVIEW }
    method jsget_GL_MODULATE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MODULATE }
    method jsget_GL_MULTISAMPLE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_MULTISAMPLE }
    method jsget_GL_NAND() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NAND }
    method jsget_GL_NEAREST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NEAREST }
    method jsget_GL_NEAREST_MIPMAP_LINEAR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NEAREST_MIPMAP_LINEAR }
    method jsget_GL_NEAREST_MIPMAP_NEAREST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NEAREST_MIPMAP_NEAREST }
    method jsget_GL_NEVER() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NEVER }
    method jsget_GL_NICEST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NICEST }
    method jsget_GL_NO_ERROR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NO_ERROR }
    method jsget_GL_NOOP() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NOOP }
    method jsget_GL_NOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NOR }
    method jsget_GL_NORMAL_ARRAY() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NORMAL_ARRAY }
    method jsget_GL_NORMALIZE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NORMALIZE }
    method jsget_GL_NOTEQUAL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NOTEQUAL }
    method jsget_GL_NUM_COMPRESSED_TEXTURE_FORMATS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_NUM_COMPRESSED_TEXTURE_FORMATS }
    method jsget_GL_ONE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ONE }
    method jsget_GL_ONE_MINUS_DST_ALPHA() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ONE_MINUS_DST_ALPHA }
    method jsget_GL_ONE_MINUS_DST_COLOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ONE_MINUS_DST_COLOR }
    method jsget_GL_ONE_MINUS_SRC_ALPHA() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ONE_MINUS_SRC_ALPHA }
    method jsget_GL_ONE_MINUS_SRC_COLOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ONE_MINUS_SRC_COLOR }
    method jsget_GL_OR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_OR }
    method jsget_GL_OR_INVERTED() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_OR_INVERTED }
    method jsget_GL_OR_REVERSE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_OR_REVERSE }
    method jsget_GL_OUT_OF_MEMORY() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_OUT_OF_MEMORY }
    method jsget_GL_PACK_ALIGNMENT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PACK_ALIGNMENT }
    method jsget_GL_PALETTE4_R5_G6_B5_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE4_R5_G6_B5_OES }
    method jsget_GL_PALETTE4_RGB5_A1_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE4_RGB5_A1_OES }
    method jsget_GL_PALETTE4_RGB8_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE4_RGB8_OES }
    method jsget_GL_PALETTE4_RGBA4_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE4_RGBA4_OES }
    method jsget_GL_PALETTE4_RGBA8_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE4_RGBA8_OES }
    method jsget_GL_PALETTE8_R5_G6_B5_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE8_R5_G6_B5_OES }
    method jsget_GL_PALETTE8_RGB5_A1_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE8_RGB5_A1_OES }
    method jsget_GL_PALETTE8_RGB8_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE8_RGB8_OES }
    method jsget_GL_PALETTE8_RGBA4_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE8_RGBA4_OES }
    method jsget_GL_PALETTE8_RGBA8_OES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PALETTE8_RGBA8_OES }
    method jsget_GL_PERSPECTIVE_CORRECTION_HINT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PERSPECTIVE_CORRECTION_HINT }
    method jsget_GL_POINT_SMOOTH() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POINT_SMOOTH }
    method jsget_GL_POINT_SMOOTH_HINT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POINT_SMOOTH_HINT }
    method jsget_GL_POINTS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POINTS }
    method jsget_GL_POINT_FADE_THRESHOLD_SIZE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POINT_FADE_THRESHOLD_SIZE }
    method jsget_GL_POINT_SIZE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POINT_SIZE }
    method jsget_GL_POLYGON_OFFSET_FILL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POLYGON_OFFSET_FILL }
    method jsget_GL_POLYGON_SMOOTH_HINT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POLYGON_SMOOTH_HINT }
    method jsget_GL_POSITION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_POSITION }
    method jsget_GL_PROJECTION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_PROJECTION }
    method jsget_GL_QUADRATIC_ATTENUATION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_QUADRATIC_ATTENUATION }
    method jsget_GL_RED_BITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_RED_BITS }
    method jsget_GL_RENDERER() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_RENDERER }
    method jsget_GL_REPEAT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_REPEAT }
    method jsget_GL_REPLACE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_REPLACE }
    method jsget_GL_RESCALE_NORMAL() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_RESCALE_NORMAL }
    method jsget_GL_RGB() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_RGB }
    method jsget_GL_RGBA() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_RGBA }
    method jsget_GL_SAMPLE_ALPHA_TO_COVERAGE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SAMPLE_ALPHA_TO_COVERAGE }
    method jsget_GL_SAMPLE_ALPHA_TO_ONE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SAMPLE_ALPHA_TO_ONE }
    method jsget_GL_SAMPLE_COVERAGE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SAMPLE_COVERAGE }
    method jsget_GL_SCISSOR_TEST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SCISSOR_TEST }
    method jsget_GL_SET() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SET }
    method jsget_GL_SHININESS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SHININESS }
    method jsget_GL_SHORT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SHORT }
    method jsget_GL_SMOOTH() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SMOOTH }
    method jsget_GL_SMOOTH_LINE_WIDTH_RANGE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SMOOTH_LINE_WIDTH_RANGE }
    method jsget_GL_SMOOTH_POINT_SIZE_RANGE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SMOOTH_POINT_SIZE_RANGE }
    method jsget_GL_SPECULAR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SPECULAR }
    method jsget_GL_SPOT_CUTOFF() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SPOT_CUTOFF }
    method jsget_GL_SPOT_DIRECTION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SPOT_DIRECTION }
    method jsget_GL_SPOT_EXPONENT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SPOT_EXPONENT }
    method jsget_GL_SRC_ALPHA() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SRC_ALPHA }
    method jsget_GL_SRC_ALPHA_SATURATE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SRC_ALPHA_SATURATE }
    method jsget_GL_SRC_COLOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SRC_COLOR }
    method jsget_GL_STACK_OVERFLOW() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_STACK_OVERFLOW }
    method jsget_GL_STACK_UNDERFLOW() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_STACK_UNDERFLOW }
    method jsget_GL_STENCIL_BITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_STENCIL_BITS }
    method jsget_GL_STENCIL_BUFFER_BIT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_STENCIL_BUFFER_BIT }
    method jsget_GL_STENCIL_TEST() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_STENCIL_TEST }
    method jsget_GL_SUBPIXEL_BITS() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_SUBPIXEL_BITS }
    method jsget_GL_TEXTURE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE }
    method jsget_GL_TEXTURE_2D() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_2D }
    method jsget_GL_TEXTURE_COORD_ARRAY() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_COORD_ARRAY }
    method jsget_GL_TEXTURE_ENV() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_ENV }
    method jsget_GL_TEXTURE_ENV_COLOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_ENV_COLOR }
    method jsget_GL_TEXTURE_ENV_MODE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_ENV_MODE }
    method jsget_GL_TEXTURE_MAG_FILTER() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_MAG_FILTER }
    method jsget_GL_TEXTURE_MIN_FILTER() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_MIN_FILTER }
    method jsget_GL_TEXTURE_WRAP_S() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_WRAP_S }
    method jsget_GL_TEXTURE_WRAP_T() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE_WRAP_T }
    method jsget_GL_TEXTURE0() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE0 }
    method jsget_GL_TEXTURE1() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE1 }
    method jsget_GL_TEXTURE2() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE2 }
    method jsget_GL_TEXTURE3() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE3 }
    method jsget_GL_TEXTURE4() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE4 }
    method jsget_GL_TEXTURE5() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE5 }
    method jsget_GL_TEXTURE6() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE6 }
    method jsget_GL_TEXTURE7() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE7 }
    method jsget_GL_TEXTURE8() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE8 }
    method jsget_GL_TEXTURE9() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE9 }
    method jsget_GL_TEXTURE10() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE10 }
    method jsget_GL_TEXTURE11() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE11 }
    method jsget_GL_TEXTURE12() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE12 }
    method jsget_GL_TEXTURE13() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE13 }
    method jsget_GL_TEXTURE14() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE14 }
    method jsget_GL_TEXTURE15() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE15 }
    method jsget_GL_TEXTURE16() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE16 }
    method jsget_GL_TEXTURE17() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE17 }
    method jsget_GL_TEXTURE18() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE18 }
    method jsget_GL_TEXTURE19() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE19 }
    method jsget_GL_TEXTURE20() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE20 }
    method jsget_GL_TEXTURE21() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE21 }
    method jsget_GL_TEXTURE22() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE22 }
    method jsget_GL_TEXTURE23() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE23 }
    method jsget_GL_TEXTURE24() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE24 }
    method jsget_GL_TEXTURE25() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE25 }
    method jsget_GL_TEXTURE26() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE26 }
    method jsget_GL_TEXTURE27() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE27 }
    method jsget_GL_TEXTURE28() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE28 }
    method jsget_GL_TEXTURE29() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE29 }
    method jsget_GL_TEXTURE30() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE30 }
    method jsget_GL_TEXTURE31() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TEXTURE31 }
    method jsget_GL_TRIANGLE_FAN() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TRIANGLE_FAN }
    method jsget_GL_TRIANGLE_STRIP() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TRIANGLE_STRIP }
    method jsget_GL_TRIANGLES() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TRIANGLES }
    method jsget_GL_TRUE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_TRUE }
    method jsget_GL_UNPACK_ALIGNMENT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_UNPACK_ALIGNMENT }
    method jsget_GL_UNSIGNED_BYTE() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_UNSIGNED_BYTE }
    method jsget_GL_UNSIGNED_SHORT() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_UNSIGNED_SHORT }
    method jsget_GL_UNSIGNED_SHORT_4_4_4_4() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_UNSIGNED_SHORT_4_4_4_4 }
    method jsget_GL_UNSIGNED_SHORT_5_5_5_1() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_UNSIGNED_SHORT_5_5_5_1 }
    method jsget_GL_UNSIGNED_SHORT_5_6_5() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_UNSIGNED_SHORT_5_6_5 }
    method jsget_GL_VENDOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_VENDOR }
    method jsget_GL_VERSION() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_VERSION }
    method jsget_GL_VERTEX_ARRAY() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_VERTEX_ARRAY }
    method jsget_GL_XOR() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_XOR }
    method jsget_GL_ZERO() is rw { $jci_GL10 or javax::microedition::khronos::opengles::GL10_jstatics.jclinit; $jsf_GL10__GL_ZERO }
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
}


JR.register('javax::microedition::khronos::opengles::GL10', javax::microedition::khronos::opengles::GL10);
JR.register('javax::microedition::khronos::opengles::GL10_jstatics', javax::microedition::khronos::opengles::GL10_jstatics);
#jdeclare: glActiveTexture_1 glAlphaFunc_2 glBindTexture_2 glBlendFunc_2 glClear_1 glClearColor_4 glClearDepthf_1 glClearStencil_1 glClientActiveTexture_1 glColor4f_4 glColorMask_4 glColorPointer_4 glCompressedTexImage2D_8 glCompressedTexSubImage2D_9 glCopyTexImage2D_8 glCopyTexSubImage2D_8 glCullFace_1 glDeleteTextures_3 glDeleteTextures_2 glDepthFunc_1 glDepthMask_1 glDepthRangef_2 glDisable_1 glDisableClientState_1 glDrawArrays_3 glDrawElements_4 glEnable_1 glEnableClientState_1 glFinish_0 glFlush_0 glFogf_2 glFogfv_3 glFogfv_2 glFrontFace_1 glFrustumf_6 glGenTextures_3 glGenTextures_2 glGetError_0 glGetIntegerv_3 glGetIntegerv_2 glGetString_1 glHint_2 glLightModelf_2 glLightModelfv_3 glLightModelfv_2 glLightf_3 glLightfv_4 glLightfv_3 glLineWidth_1 glLoadIdentity_0 glLoadMatrixf_2 glLoadMatrixf_1 glLogicOp_1 glMaterialf_3 glMaterialfv_4 glMaterialfv_3 glMatrixMode_1 glMultMatrixf_2 glMultMatrixf_1 glMultiTexCoord4f_5 glNormal3f_3 glNormalPointer_3 glOrthof_6 glPixelStorei_2 glPointSize_1 glPolygonOffset_2 glPopMatrix_0 glPushMatrix_0 glReadPixels_7 glRotatef_4 glRotatex_4 glSampleCoverage_2 glScalef_3 glScalex_3 glScissor_4 glShadeModel_1 glStencilFunc_3 glStencilMask_1 glStencilOp_3 glTexCoordPointer_4 glTexEnvf_3 glTexEnvfv_4 glTexEnvfv_3 glTexImage2D_9 glTexParameterf_3 glTexParameteri_3 glTexSubImage2D_9 glTranslatef_3 glVertexPointer_4 glViewport_4 glBegin_1 glEnd_0 glVertex3f_3 glPolygonMode_2

