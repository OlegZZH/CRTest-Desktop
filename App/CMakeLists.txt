
target_sources(${CMAKE_PROJECT_NAME} PUBLIC
        "main.cpp"
)

target_link_libraries(${CMAKE_PROJECT_NAME} PRIVATE
        Qt6::Gui
        Qt6::Concurrent
)
