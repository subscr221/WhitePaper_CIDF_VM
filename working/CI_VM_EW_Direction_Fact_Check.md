# Fact and Refactor Check Log

Source file: `ReferenceDocs/CI_VM_EW_Direction_20Jun26.docx`  
Refactored output: `working/CI_VM_EW_Direction_Refactored_IEEE.md`  
Date: 25 June 2026

## Removal checks

- Removed the source-document performance comparison between standard CI and the high-channel-count vector-matching configuration.
- Removed procurement recommendations tied to a specific high-channel-count array count.
- Replaced those claims with generic engineering language: calibration quality, coherent channels, multipath tests, ambiguity checks, and C2 fusion.

## Retained facts and source basis

| Retained fact | Verification source |
| --- | --- |
| CI derives bearing by correlating measured phase offsets with calibrated or ideal phase offsets and selecting the correlation peak. | Rohde & Schwarz application note, CI section. |
| TDOA is a network method based on time difference of arrival and benefits from signals with a clear correlation peak. | Rohde & Schwarz application note, TDOA section. |
| Calibrated array manifold tables can compensate platform perturbations such as aircraft-induced electromagnetic scattering. | US7233285B2. |
| Digital spectral/FFT calibration can store phase and amplitude correction coefficients by frequency bin. | US5056051A. |
| Multipath can distort wavefronts and MR-CIDF-type processing seeks to resolve direct and reflected components. | US7436351B2. |
| Mutual coupling is a major error source for DOA estimation and calibration is needed. | Elbir, Digital Signal Processing, 2017. |

## Diagrams

All figures are original black-and-white technical drawings. No third-party web images were copied.

Editable draw.io sources:

- `working/diagrams/ci_processing_chain.drawio`
- `working/diagrams/vector_matching_lut.drawio`
- `working/diagrams/hybrid_geolocation.drawio`
- `working/diagrams/multipath_rejection.drawio`

Markdown preview SVGs:

- `working/diagrams/ci_processing_chain.svg`
- `working/diagrams/vector_matching_lut.svg`
- `working/diagrams/hybrid_geolocation.svg`
- `working/diagrams/multipath_rejection.svg`


## Web verification notes

Verified against the following sources on 25 June 2026:

| Source | Use in refactored paper |
| --- | --- |
| Rohde & Schwarz, `Fundamentals of direction finding` | DF purpose, radiolocation methods, triangulation/AOA, TDOA, and correlative-interferometer/vector-matching terminology. |
| Rohde & Schwarz, `An Introduction to Direction Finding Methodologies` | Method-level cross-check for CI, TDOA, and hybrid AOA/TDOA discussion. |
| Google Patents, `US7233285B2 - Correlation interferometer geolocation` | Calibration array manifold, phase/amplitude array measurements, AOA ambiguity, line-of-bearing geolocation, and platform perturbation compensation concepts. |
| Google Patents, `US5056051A - Signal direction finding processor using fast Fourier transforms for receiver matching` | FFT-bin phase/amplitude calibration tables and receiver-channel correction logic. |
| Google Patents, `US7436351B2 - Multipath resolving correlation interferometer direction finding` | Multipath-resolving CI concepts, direct/reflected paths, covariance/eigen processing, calibrated manifold, and correlation search. |
| ScienceDirect, `Calibration of directional mutual coupling for antenna arrays`, Digital Signal Processing, 2017 | Mutual coupling as a major array-signal-processing error source and the role of DOA calibration. |

No retained claim depends on the removed high-channel-count comparison material.

## Mathematical notation update

Added LaTeX-formatted notation and equations to `working/CI_VM_EW_Direction_Refactored_IEEE.md` on 25 June 2026, covering:

- measured channel vector and calibrated manifold vector;
- ideal free-space steering-vector expression;
- normalised CI/VM correlation score and `arg max` bearing estimate;
- multi-frequency score aggregation;
- receiver-channel correction and relative phase/amplitude features;
- baseline phase, ambiguity, and multipath signal models;
- AOA line-of-bearing geolocation, TDOA constraint, RMSE, and 95th-percentile error metrics.

The added equations are generic engineering formulations and do not reintroduce the removed high-channel-count comparison material.

## LibreOffice math compatibility refactor

Updated `working/CI_VM_EW_Direction_Refactored_IEEE.md` on 25 June 2026 so the mathematical notation is Pandoc/LibreOffice compatible:

- changed inline math delimiters from `\(...\)` to `$...$`, because Pandoc's default Markdown-to-ODT path converts dollar-delimited LaTeX math into native ODF formula objects;
- kept display equations in `$$...$$` blocks;
- replaced raw HTML figures and tables with Pandoc Markdown figures and pipe tables, so LibreOffice receives embedded images and native Writer tables instead of stripped/raw HTML;
- generated `working/CI_VM_EW_Direction_Refactored_IEEE_LibreOffice.odt` and verified that the ODT archive is valid, includes 66 formula objects, includes 4 embedded pictures, and contains no raw LaTeX commands in `content.xml`;
- opened the generated ODT through LibreOffice headless by converting it to PDF successfully.

## Critical consistency and web-research refactor

Updated `working/CI_VM_EW_Direction_Refactored_IEEE.md` on 25 June 2026 after multi-agent critical review and web/source cross-checking. Changes made:

- removed the raw HTML/CSS style block, because the controlled output is Pandoc Markdown to LibreOffice/ODT and those CSS rules were not used by the ODT writer;
- added YAML metadata so standalone HTML conversion has a document title;
- changed the format line to state that LaTeX math is convertible to LibreOffice/ODT formulas rather than directly consumed by LibreOffice;
- added in-text numbered citations and completed reference metadata for R&S direction-finding material, the three relevant US patents, and Elbir's mutual-coupling calibration article;
- expanded the notation table to cover direction vectors, array geometry, channel correction, search grids, geolocation, TDOA/FDOA, biases, and noise terms;
- introduced `\mathbf{s}(\theta,\phi)` as a local look vector and kept `\mathbf{u}_i` for the global line-of-bearing vector after attitude/heading rotation;
- made the steering-vector and baseline phase-difference sign convention consistent;
- aligned the ambiguity equation with the normalized correlation score;
- removed `\alpha` overloading by using `\beta_\ell` for multipath path coefficients;
- standardized component notation to lower-case channel samples `y_n(f)` and `y_{\mathrm{corr},n}(f)`;
- defined geolocation dimensions and TDOA/FDOA sign conventions;
- expanded first-use acronyms including AOA, EW, TDOA, FDOA, SNR, C2, SWaP, LPI, MUSIC, ESPRIT, and GPS/INS;
- standardized spelling to American technical style.

Validation after edits:

- `pandoc --from=markdown+tex_math_dollars+pipe_tables+implicit_figures` successfully regenerated `working/CI_VM_EW_Direction_Refactored_IEEE_LibreOffice.odt`;
- ODT archive test reported no errors;
- generated ODT contains 113 formula objects and 4 embedded pictures;
- generated ODT `content.xml` contains no raw LaTeX commands for the checked math-command patterns;
- LibreOffice headless successfully converted the ODT to PDF;
- standalone HTML conversion with MathJax completed without math warnings.
