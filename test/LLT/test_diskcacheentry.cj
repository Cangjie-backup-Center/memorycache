// EXEC: cjc %import-path %L %l %f
// EXEC: ./main

import std.unittest.*
import std.unittest.testmacro.*
import memorycache.*

main(): Int64 {
    let tester = DiskentryTest()
    var test = tester.asTestSuite()
    test.runTests()
    0
}

@Test
public class DiskentryTest {
    @TestCase
    public func testNmae(): Unit {
        var entry = DiskCacheEntry("test");
        entry.setName("newname")
        @Assert(entry.getName(),"newname")
        println("true")
    }

    @TestCase
    public func testSize(): Unit {
        var entry = DiskCacheEntry("test");
        entry.setSize(9)
        @Assert(entry.getSize(),9)
        println("true")
    }

    @TestCase
    public func testString(): Unit {
        var entry = DiskCacheEntry("test");
        @Assert(entry.toString(),"test - 0")
        println("true")
    }
}
