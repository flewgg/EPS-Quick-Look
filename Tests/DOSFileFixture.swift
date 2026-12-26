import Foundation

func dosEPS(postScript: Data, preview: Data, previewFirst: Bool) -> Data {
    let headerLength = 30
    let postScriptOffset = previewFirst ? headerLength + preview.count : headerLength
    let previewOffset = previewFirst ? headerLength : headerLength + postScript.count
    var document = Data([0xC5, 0xD0, 0xD3, 0xC6])
    for field in [postScriptOffset, postScript.count, 0, 0, previewOffset, preview.count] {
        withUnsafeBytes(of: UInt32(field).littleEndian) { document.append(contentsOf: $0) }
    }
    document.append(contentsOf: [0xFF, 0xFF])
    document.append(previewFirst ? preview : postScript)
    document.append(previewFirst ? postScript : preview)
    return document
}
