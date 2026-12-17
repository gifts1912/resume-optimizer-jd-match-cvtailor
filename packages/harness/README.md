# Resume Optimizer & JD Match · CVTailor (`dsh-resume-optimizer-jd-match-cvtailor`)

Tailor a resume to a job description inside DeepSeek Harness:

- Model skill: the model runs the bundled CLI to list the job's requirements (skills, certificates, degree, years, duties), find the resume sentence that proves each one or mark it keyword-only / missing, and CVTailor checks every quote word for word.
- Edits that never invent experience: CVTailor rejects edits that add numbers, skills, certificates or names not in your resume; facts you still need to add become "[待补充：…]" placeholders.
- Your own Word file: edits go into a copy of your .docx as tracked changes (accept or reject each one in Word / WPS); a PDF resume gets a new .docx. Plus an evidence table (.docx).
- Right sidebar: a CVTailor button on open documents and a "Try Demo" pill; see the evidence table, confirm items by hand and download both files.
- `/cvtailor resume=<file> jd=<file or pasted text>` command.

Files are parsed and written on your computer; your name, phone, e-mail, ID number, address and profile links are replaced by tokens before anything reaches your model. OCR scanned PDFs first. The match score is for reference only.

https://zhiyuanv.com/cvtailor.html
