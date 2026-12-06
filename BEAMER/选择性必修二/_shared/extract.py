try:
    import pymupdf as fitz
    print("using pymupdf")
except Exception as e:
    print("pymupdf fail:", e)
    fitz = None
if fitz:
    doc = fitz.open(r"D:\数学文档\普通高中教科书·数学（A版）选择性必修第二册.pdf")
    print("Pages:", doc.page_count)
    for i in [0, 100, 150]:
        if i < doc.page_count:
            t = doc[i].get_text()
            print(f"--- Page {i} text len={len(t)} ---")
            print(t[:200])
