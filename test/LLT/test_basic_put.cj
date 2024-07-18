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
        @Assert(cache.getSize(),1)
        var res = cache.get("key")
        @Assert(res,"key".toArray())
    }
}
