// EXEC: cjc %import-path %L %l %f --test  
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import memorycache.*

@Test
public class MemorycacheBasicTestfix {
    @TestCase
    public func bug_fix_issue9(): Unit {
        var cache = LruDiskCache();
        cache.set("key", "key")
        cache.set("key", "key2")
        var res = cache.get("key")
        @Assert(res,"keykey2".toArray())
    }

    @TestCase
    public func bug_fix_issue8(): Unit {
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
    public func bug_fix_issue7(): Unit {
        var cache = FifoCache(10)
        var flag = true
        try {
            cache.remove()
        } catch (e: MemoryCacheException) {
            flag = false
        }
        @Assert(flag,true)
    }

    @TestCase
    public func bug_fix_issue6(): Unit {
        var flag = false
        try {
            FifoCache(-10)
        } catch (e: MemoryCacheException) {
            flag = true
        }
        @Assert(flag,true)
    }
}
