#!/bin/bash

# --- Script Configuration ---
# 设置脚本在遇到错误时立即退出
set -e

# --- Paths ---
# 请根据你的实际情况修改这里的路径
# ABC 可执行文件的完整路径
ABC_EXECUTABLE="/home/chenchen/yosys/abc/abc"

# 第一个 AIG 文件 (通常是综合后的门级网表)
GATE_AIG_FILE="/home/chenchen/yosys/syn_ys1/gate.aig"

# 第二个 AIG 文件 (通常是原始的 RTL)
RTL_AIG_FILE="/home/chenchen/yosys/syn_ys1/rtl.aig"


# --- Pre-run Checks ---
# 检查 ABC 可执行文件是否存在
if [ ! -x "${ABC_EXECUTABLE}" ]; then
    echo "错误: ABC 可执行文件未找到或没有执行权限: ${ABC_EXECUTABLE}"
    exit 1
fi

# 检查输入的 AIG 文件是否存在
if [ ! -f "${GATE_AIG_FILE}" ]; then
    echo "错误: Gate AIG 文件未找到: ${GATE_AIG_FILE}"
    exit 1
fi

if [ ! -f "${RTL_AIG_FILE}" ]; then
    echo "错误: RTL AIG 文件未找到: ${RTL_AIG_FILE}"
    exit 1
fi


# --- Main Execution ---
echo "=== 开始使用 ABC 进行等价性检查 ==="
echo "Gate AIG: ${GATE_AIG_FILE}"
echo "RTL AIG:  ${RTL_AIG_FILE}"
echo "------------------------------------"

# 使用 -c 选项来执行一长串由分号分隔的命令
# 这是将你的交互式命令序列转换为单行命令的标准方法
# COMMAND_STRING="read ${GATE_AIG_FILE}; init -z; read ${RTL_AIG_FILE}; init -z; miter -n; dprove -v"
COMMAND_STRING="read ${GATE_AIG_FILE}; init -z; read ${RTL_AIG_FILE}; init -z; miter -n; dprove -brjopu;pdr"
# 执行 ABC
"${ABC_EXECUTABLE}" -c "${COMMAND_STRING}"

echo "------------------------------------"
echo "=== ABC 等价性检查执行完毕 ==="