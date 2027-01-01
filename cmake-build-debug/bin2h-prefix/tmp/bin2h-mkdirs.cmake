# Distributed under the OSI-approved BSD 3-Clause License.  See accompanying
# file Copyright.txt or https://cmake.org/licensing for details.

cmake_minimum_required(VERSION 3.5)

# If CMAKE_DISABLE_SOURCE_CHANGES is set to true and the source directory is an
# existing directory in our source tree, calling file(MAKE_DIRECTORY) on it
# would cause a fatal error, even though it would be a no-op.
if(NOT EXISTS "C:/Users/jakev/CLionProjects/CSE2_3dvfx/bin2h")
  file(MAKE_DIRECTORY "C:/Users/jakev/CLionProjects/CSE2_3dvfx/bin2h")
endif()
file(MAKE_DIRECTORY
  "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix/src/bin2h-build"
  "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix"
  "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix/tmp"
  "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix/src/bin2h-stamp"
  "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix/src"
  "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix/src/bin2h-stamp"
)

set(configSubDirs )
foreach(subDir IN LISTS configSubDirs)
    file(MAKE_DIRECTORY "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix/src/bin2h-stamp/${subDir}")
endforeach()
if(cfgdir)
  file(MAKE_DIRECTORY "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/bin2h-prefix/src/bin2h-stamp${cfgdir}") # cfgdir has leading slash
endif()
