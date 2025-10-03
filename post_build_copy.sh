#!/bin/bash

# A script for copying the necessary files after building the Candle project

BUILD_DIR="build/src/candle"
SRC_DIR="src"

echo "Copying Candle plugins..."
cp -r ${SRC_DIR}/candleplugins ${BUILD_DIR}/

echo "Copying scriptbindings libraries..."
mkdir -p ${BUILD_DIR}/script
cp build/src/scriptbindings/qtbindings/qtscript_core/libqtscript_core.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_custom/libqtscript_custom.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_gui/libqtscript_gui.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_multimedia/libqtscript_multimedia.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_network/libqtscript_network.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_opengl/libqtscript_opengl.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_printsupport/libqtscript_printsupport.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_sql/libqtscript_sql.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_uitools/libqtscript_uitools.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_widgets/libqtscript_widgets.so ${BUILD_DIR}/script/
cp build/src/scriptbindings/qtbindings/qtscript_xml/libqtscript_xml.so ${BUILD_DIR}/script/

echo "Copying designer plugins..."
mkdir -p ${BUILD_DIR}/designerplugins
cp build/src/designerplugins/cameraplugin/libcameraplugin.so ${BUILD_DIR}/designerplugins/ 2>/dev/null || true
cp build/src/designerplugins/customwidgetsplugin/libcustomwidgetsplugin.so ${BUILD_DIR}/designerplugins/ 2>/dev/null || true

echo "Ready! All necessary files have been copied."
