@_cdecl("app_main")
func main() {
  print("Hello from Swift!")

  var flashSize: UInt32 = 0
  if esp_flash_get_size(nil, &flashSize) != ESP_OK {
    print("esp_flash_get_size failed")
    return
  }

  var chipInfo = esp_chip_info_t()

  esp_chip_info(&chipInfo)

  let CHIP_FEATURE_EMB_FLASH: UInt32 = 1 << 0 //!< Chip has embedded flash memory

  let isEmbedded = (chipInfo.features & UInt32(CHIP_FEATURE_EMB_FLASH)) != 0
  let flashType = isEmbedded ? "embedded" : "external"

  print("\(flashSize / (1024*1024))MB \(flashType) flash")
  print("Minimum free heap size: \(esp_get_free_heap_size()) bytes")

}
