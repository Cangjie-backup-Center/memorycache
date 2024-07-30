/*
 * @Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package memorycache

public class DiskCacheEntry {
    private var name: String = ""
    private var size: Int64 = 0

    protected init(name: String) {
        this.name = name
    }

    protected init(name: String, size: Int64) {
        this.name = name
        this.size = size
    }

    public func getName(): String {
        return name
    }

    public func getSize(): Int64 {
        return this.size
    }

    public func toString(): String {
        return "${name} - ${size}"
    }
}
