cmake_minimum_required(VERSION 3.16)
project(cpp_test CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(MPI REQUIRED)
find_package(OpenMP REQUIRED)
find_package(Armadillo REQUIRED)

add_executable(cpp_test main.cpp)
target_include_directories(cpp_test PRIVATE ${ARMADILLO_INCLUDE_DIRS})
target_link_libraries(cpp_test PRIVATE
    MPI::MPI_CXX
    OpenMP::OpenMP_CXX
    ${ARMADILLO_LIBRARIES}
)
