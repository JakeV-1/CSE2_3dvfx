if (NOT EXISTS "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/install_manifest.txt")
    message(FATAL_ERROR "Cannot find install manifest: \"C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/install_manifest.txt\"")
endif(NOT EXISTS "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/install_manifest.txt")

file(READ "C:/Users/jakev/CLionProjects/CSE2_3dvfx/cmake-build-debug/install_manifest.txt" files)
string(REGEX REPLACE "\n" ";" files "${files}")
foreach (file ${files})
    message(STATUS "Uninstalling \"$ENV{DESTDIR}${file}\"")
    execute_process(
        COMMAND C:/Users/jakev/AppData/Local/Programs/CLion 2/bin/cmake/win/x64/bin/cmake.exe -E remove "$ENV{DESTDIR}${file}"
        OUTPUT_VARIABLE rm_out
        RESULT_VARIABLE rm_retval
    )
    if(NOT ${rm_retval} EQUAL 0)
        message(FATAL_ERROR "Problem when removing \"$ENV{DESTDIR}${file}\"")
    endif (NOT ${rm_retval} EQUAL 0)
endforeach(file)

