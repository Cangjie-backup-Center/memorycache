// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*

@Test
public class TestFifoCache{
    @TestCase
    func L0_Test_FifoCache_01(): Unit {
        var fc= FifoCache(56)
        fc.put("L0_FifoCache_one","content-one")
        fc.put("L0_FifoCache_two","content-two")
        var re=fc.get("L0_FifoCache_two").getOrThrow()
        @Assert(re,"content-two")
    }
    @TestCase
    func L0_Test_FifoCache_02(): Unit {
        var fc= FifoCache(35)
        fc.put("L0_FifoCache_three","content-three")
        fc.put("L0_FifoCache_four","content-four")
        fc.remove()
        var re=fc.get("L0_FifoCache_three")
        @Assert(re.isNone(),true)
        re=fc.get("L0_FifoCache_four")
        @Assert(re.isNone(),false)
    }
}