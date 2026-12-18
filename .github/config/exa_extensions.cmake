#
# This config file holds all extensions of the exa build: they are built from the same tree as the engine
#
# to build duckdb with this configuration run:
#   EXTENSION_CONFIGS=.github/config/exa_extensions.cmake make
#
#  Several of these extensions require vcpkg, so a merged manifest must be created first (see
#  out_of_tree_extensions.cmake).

# spatial.cmake only loads spatial for the complete extension set
set(BUILD_COMPLETE_EXTENSION_SET 1)

include("${CMAKE_CURRENT_LIST_DIR}/extensions/inet.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/extensions/ducklake.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/extensions/httpfs.cmake")
# linked, so that installs from the bucket, which refuses plain http, go over https
duckdb_extension_statically_link(httpfs)
include("${CMAKE_CURRENT_LIST_DIR}/extensions/aws.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/extensions/postgres_scanner.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/extensions/spatial.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/extensions/avro.cmake")
include("${CMAKE_CURRENT_LIST_DIR}/extensions/iceberg.cmake")

duckdb_extension_load(tpcds)
duckdb_extension_load(tpch)
duckdb_extension_load(autocomplete)
duckdb_extension_statically_link(autocomplete)

duckdb_extension_load(vectorscan
    GIT_URL https://github.com/ExaForce/vectorscan
    GIT_TAG 8dbb02fac12790ad5f95d97d794d3a694fa807f4
    SUBMODULES extension-ci-tools
    )

# the v2.0 branch build for DuckDB v2.0.1
duckdb_extension_load(datasketches
    GIT_URL https://github.com/ExaForce/datasketches
    GIT_TAG 9b993bae091698912123d4d3cae73c55e3c460e3
    )
