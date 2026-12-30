# 2027 届八省联合（T8）调研考试数学试卷 LaTeX 工程

本工程使用 `exam-zh` 文档类制作，包含学生版与教师版：

- `student.tex`：学生版，隐藏答案、解析和点评，填空题显示横线。
- `teacher.tex`：教师版，显示答案、解析、张云帆点评，并以红色标出正确选项和答案。
- `T8_exam.tex`：试卷主体，两个版本共用。
- `build.ps1`：在 Windows PowerShell 中连续编译两遍并复制生成中文文件名的 PDF。

## 编译方法

在本目录双击 `build.bat`，或打开 PowerShell 执行：

```powershell
.\build.ps1
```

也可手动编译：

```powershell
xelatex -interaction=nonstopmode -halt-on-error student.tex
xelatex -interaction=nonstopmode -halt-on-error student.tex
xelatex -interaction=nonstopmode -halt-on-error teacher.tex
xelatex -interaction=nonstopmode -halt-on-error teacher.tex
```

## 图形说明

试卷中的函数图象、椭圆、正方体、截面圆、立体几何图和双曲线四边形均使用 TikZ 绘制，未嵌入原 PDF 截图。
