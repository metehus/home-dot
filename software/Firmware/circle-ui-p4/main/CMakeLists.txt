# reference: https://github.com/swiftlang/swift-embedded-examples/blob/main/esp32-led-strip-sdk/main/CMakeLists.txt

if(WIN32)
  set(devnull NUL)
else()
  set(devnull /dev/null)
endif()


idf_component_register(SRCS ${devnull}
  PRIV_INCLUDE_DIRS  "."
  PRIV_REQUIRES idf_swift
)


idf_component_register_swift(${COMPONENT_LIB}
    BRIDGING_HEADER "${CMAKE_CURRENT_LIST_DIR}/BridgingHeader.h"
    SRCS "Main.swift"
)