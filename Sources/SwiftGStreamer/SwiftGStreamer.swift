import CGStreamer

public struct GstWrapper {
    public init() {
        gst_init(nil, nil)
    }

    public func version() -> String {
        let v = gst_version_string()
        return String(cString: v!)
    }
}

