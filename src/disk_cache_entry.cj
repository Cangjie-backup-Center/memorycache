/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package memorycache

public class DiskCacheEntry {
    private var name: String = ""
    private var size: Int64 = 0

    public init(name: String) {
        this.name = name
    }

    public init(name: String, size: Int64) {
        this.name = name
        this.size = size
    }

    public func getNmae(): String {
        return name
    }

    public func setNmae(name: String) {
        this.name = name
    }
   
    public func setSize(size:Int64) {
        this.size = size
    }

    public func getSize() {
        return this.size
    }

    public func toString(): String {
        return "${name} - ${size}"
    }
}