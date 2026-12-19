"""Optional build of the reading copy using typst and PyMuPDF."""
# Copyright 2026 Michael S. Moniz
# SPDX-License-Identifier: Apache-2.0
from pathlib import Path
import sys
import fitz
import typst

ROOT=Path(__file__).resolve().parents[1]
TOC=[[1, 'Summary and model', 1], [1, '1   Seven-task examples', 1], [1, '2   The extraction theorem', 2], [1, '3A   A limit on early returns', 4], [1, '3B   A limit on affected tasks', 6], [2, 'Equality and end rows', 7], [2, 'The row boundary and the upper bound', 8], [2, 'The construction', 9], [2, 'The two excluded task counts', 10], [1, '4   Hardness and counting', 11], [1, '5   When a single sum suffices', 13], [1, '6   An exact algorithm', 13], [1, '7   Reproduction and scope', 14], [2, 'Larger profile checks', 16], [1, 'Contributions and references', 17], [1, 'Visual guide to Theorem 2B', 18]]
def make_pdf(output):
    if output.exists():
        raise FileExistsError("Choose a fresh filename for the rebuilt PDF")
    data=typst.compile(str(ROOT / "source/paper.typ"),timestamp=1797651552)
    with fitz.open(stream=data,filetype='pdf') as doc:
        if len(doc)!=18:
            raise RuntimeError("Unexpected pagination. Check fonts before using this file.")
        doc.set_toc(TOC)
        info=doc.metadata
        info["subject"]="Finite pinwheel covering, Paper II. Preprint v1.0. No external peer review."
        info["keywords"]="minimum separation, finite pinwheel covering, scheduling, bin covering, machine covering, combinatorial optimization"
        doc.set_metadata(info)
        doc.save(str(output),garbage=3,deflate=True,no_new_id=True)
    print(output.name,"created with",len(TOC),"bookmarks")

if __name__=="__main__":
    make_pdf(Path(sys.argv[1]) if len(sys.argv)>1 else Path('rebuilt.pdf'))
