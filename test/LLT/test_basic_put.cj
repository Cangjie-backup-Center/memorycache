// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import memorycache.*

main(): Int64 {
    let tester = MemorycacheBasicTest()
    var test = tester.asTestSuite()
    test.runTests()
    0
}

@Test
public class MemorycacheBasicTest {
    @TestCase
    public func testPut(): Unit {
        var cache = LruDiskCache();
        cache.set("key", "key")
        @Assert(cache.getSize(),3)
        var res = cache.get("key")
        @Assert(res,"key".toArray())
    }

    @TestCase
    public func testPath(): Unit {
        var cache = LruDiskCache();
        var defaultpath = cache.getPath()
        @Assert(defaultpath,"./cache/LruDiskCache/")
    }

    @TestCase
    public func testMaxSize(): Unit {
        var cache = LruDiskCache();
        var size = cache.getMaxSize()
        @Assert(size,3 * 1024 * 1024)
    }

    @TestCase
    public func testset(): Unit {
        var cache = LruDiskCache();
        var val: Array<Byte> = [5, 4, 0]
        cache.set("key", val)
        @Assert(cache.getSize(),3)
        var res = cache.get("key")
        @Assert(res,val)
    }

    @TestCase
    public func testset2(): Unit {
        var cache = LruDiskCache();
        var val: Array<Byte> = [5, 4, 0]
        cache["key", val]
        @Assert(cache.getSize(),3)
        var res = cache.get("key")
        @Assert(res,val)
    }

    @TestCase
    public func testset3(): Unit {
        var cache = LruDiskCache();
        var val = "value"
        cache["key", val]
        @Assert(cache.getSize(),5)
        var res = cache.get("key")
        @Assert(res,val.toArray())
    }

    @TestCase
    public func testContains(): Unit {
        var cache = LruDiskCache();
        var val = "value"
        cache["key", val]
        var res = cache.contains("key")
        @Assert(res,true)
    }

    @TestCase
    public func setMaxSize(): Unit {
        var cache = LruDiskCache();
        var flag = false
        try {
            cache.setMaxSize(-1)
        } catch (e: MemoryCacheException) {
            flag = true
        }
        @Assert(flag,true)
    }

    @TestCase
    public func setMaxSize2(): Unit {
        var cache = LruDiskCache();
        var flag = false
        try {
            cache.set("key1", "1")
            cache.set("key2", "2")
            cache.setMaxSize(1)
        } catch (e: Exception) {
            e.printStackTrace()
        }
        @Assert(flag,true)
    }

    @TestCase
    public func setException(): Unit {
        var err = MemoryCacheException();
        try {
            throw err
        } catch (e: MemoryCacheException) {
            @Assert(e.toString(),"MemoryCacheException:")
        }
    }

    @TestCase
    public func getCacheMap(): Unit {
        var cache = LruDiskCache();
        var flag = true
        try {
            cache.set("key1", "1")
            cache.set("key2", "2")
            cache.setMaxSize(1)
            var mapsize = cache.getCacheMap().size()
            @Assert(mapsize,2)
        } catch (e: Exception) {
            flag = false
        }
        @Assert(flag,true)
    }
}
