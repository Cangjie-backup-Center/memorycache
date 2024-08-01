// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import memorycache.*

@Test
public class TestMemoryCache{
    @TestCase
    func L0_Test_MemoryCache_01(): Unit {
        var mc= MemoryCache(56)
        @Assert(mc.getCapacity(),56)
    }
    @TestCase
    func L0_Test_MemoryCache_02(): Unit {
        var mc= MemoryCache(7)
        mc.put("MemoryCache-content-one","content")
        mc.put("MemoryCache-content-one","content")
        var re=mc.get("MemoryCache-content-one").getOrThrow()
        @Assert(re,"content")
    }
    @TestCase
    func L0_Test_MemoryCache_03(): Unit {
        var mc= MemoryCache(35)
        @Assert(mc.remove("MemoryCache-removet-one").isNone(),true)
    }
}