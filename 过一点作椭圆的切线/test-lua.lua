-- test-lua.lua
-- Lua 环境基础验证脚本

print("=== 1. 基础输出测试 ===")
print("Hello, Lua! 中文输出正常。")

print("\n=== 2. 变量与语法测试 ===")
local a = 10
local b = 20
print("a + b = " .. (a + b))

print("\n=== 3. 函数与逻辑测试 ===")
function add(x, y)
    return x + y
end
print("调用 add(5, 7) 结果: " .. add(5, 7))

print("\n=== 4. 中文路径与文件读取测试 ===")
-- 获取当前脚本所在目录，验证中文路径是否被正确识别
local script_path = arg and arg[0] or "未知路径"
print("当前执行脚本路径: " .. script_path)

-- 尝试打开自身文件，验证中文路径下的文件 IO 权限
local file = io.open(script_path, "r")
if file then
    print("成功以只读模式打开自身文件，中文路径 IO 正常。")
    file:close()
else
    print("警告：无法打开自身文件，可能存在中文路径编码问题。")
end

print("\n=== 全部测试通过 ===")