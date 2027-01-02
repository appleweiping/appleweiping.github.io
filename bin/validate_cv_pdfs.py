#!/usr/bin/env python3
"""Validate the two-page English CV PDF and optionally rasterize every page."""

from __future__ import annotations

import argparse
import hashlib
import shutil
import struct
import subprocess
import tempfile
from pathlib import Path

from pypdf import PdfReader


ROOT = Path(__file__).resolve().parents[1]
PDF_DIRECTORY = ROOT / "assets" / "pdf"
CANONICAL_PDF = PDF_DIRECTORY / "Weiping_Yan_CV_en.pdf"
COMPATIBILITY_PDF = PDF_DIRECTORY / "Weiping_Yan_CV.pdf"

EXPECTED_TEXT = [
    "Weiping Yan",
    "University of Minnesota, Twin Cities",
    "B.S. in Computer Science and Electrical Engineering (Double Major)",
    "2024 – 2028 (Expected)",
    "GPA: 4.0/4.0",
    "71.1%",
    "+25.5%",
    "80.1%",
    "90.7%",
    "The Affiliated High School to Hangzhou Normal University",
    "Sachin S. Sapatnekar",
    "Michael W. Coughlin",
    "Seongjin Choi",
    "Minnesota NLP Group",
    "The Chinese University of Hong Kong",
    "Eindhoven University of Technology",
    "Soummya Kar",
    "VERIAS:",
    "PRISM:",
    "SPECTRA:",
    "2612.50620",
    "STRATA:",
    "2611.39313",
    "LUSTRE:",
    "GAMUT:",
    "FLIGHT:",
    "CRAFT:",
    "TempoRAC:",
    "ALTER:",
    "TideRec:",
    "TGLRec:",
    "CASDRec:",
    "VCH-SegFormer",
    "Aletheia",
    "Euporia",
    "Oneiros",
    "EURYNOME",
    "MOIRAI",
    "CADENCE",
    "OpenRAM",
    "mstar",
    "IFBench",
    "Tianshou",
    "PISA",
    "FLARE",
    "Kaggle Bronze Medal",
    "TU/e Honors Academy & TU Delft Honours Programme",
    "AMC 12 Certificate of Distinction",
    "AIME Qualifier",
    "Deep Learning Specialization",
    "Machine Learning Specialization",
]

FORBIDDEN_TEXT = [
    "Delft University of Technology",
    "The Chinese University of Hong Kong, Shenzhen",
    "Shenzhen, China",
    "Shanghai Foreign Language School",
    "Eastern Institute of Technology",
    "Zhangjiang",
    "Veylora",
    "MIT OpenCourseWare",
    "Honours Programme Bachelor",
    "Submitted to",
    "under review",
    "Manuscript",
    "link pending",
    "OAM-GA",
    "RACER-T",
    "PEAR:",
    "ICASSP",
    "TGRS",
]

EXPECTED_FONT = "TeXGyreTermes"
EXPECTED_PAGE_SIZE = (612.0, 792.0)
EXPECTED_PAGES = 2
EXPECTED_URIS = {
    "mailto:yan00944@umn.edu",
    "mailto:vipinapple986@gmail.com",
    "https://appleweiping.github.io/",
    "https://github.com/appleweiping",
    "https://www.linkedin.com/in/weiping-yan-b62567383",
    "https://scholar.google.com/citations?user=gK6JtzsAAAAJ",
    "https://orcid.org/0009-0004-0112-0685",
    "https://arxiv.org/abs/2612.50620",
    "https://arxiv.org/abs/2611.39313",
    "https://github.com/appleweiping/SPECTRA",
    "https://github.com/appleweiping/LUSTRE",
    "https://github.com/appleweiping/GAMUT",
    "https://github.com/appleweiping/FLIGHT",
    "https://github.com/appleweiping/TempoRAC",
    "https://github.com/appleweiping/kaggle-santa-2025-packing-lab",
    "https://github.com/appleweiping/Aletheia",
    "https://github.com/appleweiping/Euporia",
    "https://github.com/appleweiping/Oneiros",
    "https://github.com/appleweiping/EURYNOME",
    "https://github.com/appleweiping/MOIRAI",
    "https://github.com/appleweiping/CADENCE",
    "https://doi.org/10.54254/2753-8818/8/20240361",
    "https://www.kaggle.com/certification/competitions/weipingyan/santa-2025",
    "https://educationguide.tue.nl/programs/honors-academy",
    "https://www.tudelft.nl/en/student/eemcs-student-portal/education/honours-programme",
}


class ValidationError(RuntimeError):
    """Raised when a CV artifact violates the publication contract."""


def sha256(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def indirect_object(value):
    return value.get_object() if hasattr(value, "get_object") else value


def font_records(reader: PdfReader) -> list[tuple[str, bool, bool]]:
    records: dict[str, tuple[str, bool, bool]] = {}
    for page in reader.pages:
        resources = indirect_object(page.get("/Resources") or {})
        fonts = indirect_object(resources.get("/Font") or {})
        for font_reference in fonts.values():
            font = indirect_object(font_reference)
            base_font = str(font.get("/BaseFont") or "(unnamed)")
            has_unicode_map = "/ToUnicode" in font
            descendants = font.get("/DescendantFonts") or [font]
            embedded = False
            for descendant_reference in descendants:
                descendant = indirect_object(descendant_reference)
                descriptor = indirect_object(descendant.get("/FontDescriptor") or {})
                if any(key in descriptor for key in ("/FontFile", "/FontFile2", "/FontFile3")):
                    embedded = True
            records[base_font] = (base_font, embedded, has_unicode_map)
    return sorted(records.values())


def uri_annotations(reader: PdfReader) -> set[str]:
    uris: set[str] = set()
    for page in reader.pages:
        for annotation_reference in page.get("/Annots") or []:
            annotation = indirect_object(annotation_reference)
            action = indirect_object(annotation.get("/A") or {})
            uri = action.get("/URI")
            if uri:
                uris.add(str(uri))
    return uris


def png_dimensions(path: Path) -> tuple[int, int]:
    header = path.read_bytes()[:24]
    if len(header) != 24 or header[:8] != b"\x89PNG\r\n\x1a\n":
        raise ValidationError(f"{path} is not a valid PNG screenshot")
    return struct.unpack(">II", header[16:24])


def rasterize(path: Path, directory: Path) -> int:
    executable = shutil.which("pdftoppm")
    if not executable:
        raise ValidationError("pdftoppm is required to rasterize and verify every CV page")

    prefix = directory / "en"
    process = subprocess.run(
        [executable, "-png", "-r", "110", str(path), str(prefix)],
        check=False,
        capture_output=True,
        text=True,
    )
    if process.returncode != 0:
        raise ValidationError(f"pdftoppm failed for {path.name}: {process.stderr.strip()}")

    screenshots = sorted(directory.glob("en-*.png"))
    if len(screenshots) != EXPECTED_PAGES:
        raise ValidationError(f"{path.name} should rasterize to {EXPECTED_PAGES} page(s), found {len(screenshots)}")
    for screenshot in screenshots:
        width, height = png_dimensions(screenshot)
        if width < 800 or height < 1000:
            raise ValidationError(f"{screenshot.name} is unexpectedly small: {width}x{height}")
    return len(screenshots)


def validate_pdf(path: Path) -> tuple[int, int, list[str]]:
    if not path.is_file() or path.stat().st_size == 0:
        raise ValidationError(f"missing or empty PDF: {path}")
    if path.read_bytes()[:5] != b"%PDF-":
        raise ValidationError(f"{path.name} does not have a PDF signature")

    reader = PdfReader(str(path))
    if reader.is_encrypted:
        raise ValidationError(f"{path.name} must not be encrypted")
    if len(reader.pages) != EXPECTED_PAGES:
        raise ValidationError(f"{path.name} should contain {EXPECTED_PAGES} page(s), found {len(reader.pages)}")

    first_page = reader.pages[0]
    width = float(first_page.mediabox.width)
    height = float(first_page.mediabox.height)
    expected_width, expected_height = EXPECTED_PAGE_SIZE
    if abs(width - expected_width) > 1.0 or abs(height - expected_height) > 1.0:
        raise ValidationError(f"{path.name} has page size {width:.2f}x{height:.2f} pt, expected {expected_width}x{expected_height}")

    text = "\n".join(page.extract_text() or "" for page in reader.pages)
    if len(text.strip()) < 2_000:
        raise ValidationError(f"{path.name} has too little selectable text: {len(text.strip())} characters")
    compact_text = "".join(text.split())
    for phrase in EXPECTED_TEXT:
        if "".join(phrase.split()) not in compact_text:
            raise ValidationError(f"{path.name} is missing selectable text {phrase!r}")
    for phrase in FORBIDDEN_TEXT:
        if "".join(phrase.split()).lower() in compact_text.lower():
            raise ValidationError(f"{path.name} contains forbidden wording {phrase!r}")

    fonts = font_records(reader)
    if not fonts or not any(EXPECTED_FONT in name for name, _embedded, _unicode in fonts):
        raise ValidationError(f"{path.name} does not use the expected {EXPECTED_FONT} font")
    invalid_fonts = [name for name, embedded, unicode_map in fonts if not embedded or not unicode_map]
    if invalid_fonts:
        raise ValidationError(f"{path.name} has fonts without embedding or Unicode maps: {invalid_fonts}")

    uris = uri_annotations(reader)
    missing_uris = EXPECTED_URIS - uris
    if missing_uris:
        raise ValidationError(f"{path.name} is missing URI annotations: {sorted(missing_uris)}")

    return len(text.strip()), len(uris), [name for name, _embedded, _unicode in fonts]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--skip-render",
        action="store_true",
        help="Skip the pdftoppm rasterization step (for environments without Poppler).",
    )
    arguments = parser.parse_args()

    text_length, uri_count, _fonts = validate_pdf(CANONICAL_PDF)

    if not COMPATIBILITY_PDF.is_file():
        raise ValidationError(f"missing English compatibility PDF: {COMPATIBILITY_PDF}")
    if sha256(COMPATIBILITY_PDF) != sha256(CANONICAL_PDF):
        raise ValidationError("Weiping_Yan_CV.pdf is not an exact copy of Weiping_Yan_CV_en.pdf")

    screenshot_count = 0
    if not arguments.skip_render and shutil.which("pdftoppm"):
        with tempfile.TemporaryDirectory(prefix="weiping-cv-pages-") as temporary_directory:
            screenshot_count = rasterize(CANONICAL_PDF, Path(temporary_directory))

    render_detail = "render skipped" if screenshot_count == 0 else f"{screenshot_count} page screenshots verified"
    print(f"CV PDF is valid (en: {text_length} text chars, {uri_count} unique URI links; {render_detail}).")
    return 0


if __name__ == "__main__":
    try:
        raise SystemExit(main())
    except ValidationError as error:
        raise SystemExit(f"CV PDF validation failed: {error}")
