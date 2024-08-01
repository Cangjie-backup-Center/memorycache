// 3rd_party_lib:memorycache/target/memorycache
// 3rd_party_lib_ohos:memorycache/target/aarch64-linux-ohos/memorycache

import std.math.*
import std.fs.*
import std.collection.*
import memorycache.*

var count=0
@Test
public class TestCustomMap{
    @TestCase
    func L1_Test_CustomMap_clear_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-clear-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),false)
        re.clear()
        @Assert(re.isEmpty(),true)
    }
    @TestCase
    func L1_Test_CustomMap_clear_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),true)
        re.clear()
        @Assert(re.isEmpty(),true)
    }
    @TestCase
    func L1_Test_CustomMap_each_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-getCacheMap-04","312306")
        ldc.set("key-getCacheMap-05","312306")
        var re=ldc.getCacheMap()
        count=0
        re.each(test)
        @Assert(count,2)
    }
    @TestCase
    func L1_Test_CustomMap_each_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        count=0
        re.each(test)
        @Assert(count,0)
    }
    @TestCase
    func L1_Test_CustomMap_get_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-get-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.get("key-get-04").getOrThrow().getName(),"key-get-04")

    }
    @TestCase
    func L1_Test_CustomMap_get_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.get("key-get-05").isNone(),true)
    }
    @TestCase
    func L1_Test_CustomMap_getFirstKey_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-getCacheMap-03","312305")
        ldc.set("key-getCacheMap-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.getFirstKey(),"key-getCacheMap-03")
    }
    @TestCase
    func L1_Test_CustomMap_hasKey_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-getCacheMap-03","312305")
        ldc.set("key-getCacheMap-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.hasKey("key-getCacheMap-04"),true)
    }
    @TestCase
    func L1_Test_CustomMap_hasKey_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.hasKey("key-getCacheMap-04"),false)
    }
    @TestCase
    func L1_Test_CustomMap_isEmpty_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-isEmpty-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),false)

    }
    @TestCase
    func L1_Test_CustomMap_isEmpty_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),true)
    }
    @TestCase
    func L1_Test_CustomMap_keys_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-keys-04","312306")
        ldc.set("key-keys-05","312306")
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),false)
        var allKey=re.keys()
        @Assert(allKey.size,2)
    }
    @TestCase
    func L1_Test_CustomMap_keys_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),true)
        var allKey=re.keys()
        @Assert(allKey.size,0)
    }
    @TestCase
    func L1_Test_CustomMap_remove_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-remove-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),false)
        @Assert(re.remove("key-remove-04"),true)
        @Assert(re.isEmpty(),true)
    }
    @TestCase
    func L1_Test_CustomMap_remove_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.isEmpty(),true)
        @Assert(re.remove("key-remove-05"),false)
        @Assert(re.isEmpty(),true)
    }
    @TestCase
    func L1_Test_CustomMap_size_01(): Unit {
        var ldc= LruDiskCache()
        ldc.set("key-remove-04","312306")
        var re=ldc.getCacheMap()
        @Assert(re.size(),1)
    }
    @TestCase
    func L1_Test_CustomMap_size_02(): Unit {
        var ldc= LruDiskCache()
        var re=ldc.getCacheMap()
        @Assert(re.size(),0)
    }
}
public func test(k:String,v:DiskCacheEntry) {
    count+=1
    println(k)
    println(v.getName())
}