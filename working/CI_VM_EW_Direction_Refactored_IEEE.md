---
title: "Correlative Interferometry and Vector Matching for EW Direction Finding"
date: "25 June 2026"
---

# Correlative Interferometry and Vector Matching for EW Direction Finding

**Technical white paper — shortened IEEE-style draft**  
**Date:** 25 June 2026  
**Format:** Pandoc Markdown with LaTeX math convertible to LibreOffice/ODT formulas, black-and-white figures, and tables

## Abstract

Correlative Interferometry (CI) with Vector Matching (VM) estimates the angle of arrival (AOA) of an RF emitter by comparing measured array data with a calibrated reference manifold [1]. It is useful in Electronic Warfare Support (ES) because it gives a passive bearing from one receive site, can support wide frequency ranges when the antenna and manifold are calibrated over the operating band, and can include platform and receiver errors in calibration. This paper gives a compact technical view of CI/VM, its calibration needs, operational limits, and use in multi-sensor EW architectures. The language is kept simple for engineering and procurement review.

**Index Terms—** angle of arrival, array manifold, calibration, correlative interferometry, direction finding, electronic warfare, vector matching.

## Mathematical Notation

Scalars are written in italic, vectors in bold lower-case, and matrices in bold upper-case. The constant $j=\sqrt{-1}$ is used for complex baseband notation. The operator $\cdot^{H}$ denotes Hermitian transpose, $\lVert\cdot\rVert_2$ denotes the Euclidean norm, $\angle(\cdot)$ denotes phase angle, and $\operatorname{wrap}_{\pi}(\cdot)$ wraps phase to $(-\pi,\pi]$. All angular quantities in equations are in radians unless otherwise stated; acceptance-test reports may convert angular errors to degrees. Key symbols are:

| Symbol | Meaning |
| --- | --- |
| $N$ | Number of coherent receive channels or antenna elements. |
| $f$, $\lambda=c/f$ | Frequency and corresponding wavelength. |
| $\theta,\phi$ | Azimuth and elevation trial angles in the local DF frame. |
| $\mathbf{s}(\theta,\phi)$ | Unit look vector from the sensor phase center toward the emitter. |
| $\mathbf{r}_n$ | Position vector of antenna element $n$ relative to the array phase reference. |
| $\mathbf{b}_{mn}$ | Baseline vector $\mathbf{r}_m-\mathbf{r}_n$ between elements $m$ and $n$. |
| $\mathbf{y}(f)$ | Measured complex channel vector at frequency $f$. |
| $\mathbf{a}(\theta,\phi,f)$ | Calibrated array-manifold vector for a candidate arrival direction. |
| $C(\theta,\phi,f)$ | Normalized CI/VM correlation or vector-match score. |
| $\Omega$ | Angle-search grid. |
| $\mathcal{K}$ | Set of frequency bins used for score combination. |
| $J(\theta,\phi)$ | Multi-frequency CI/VM score. |
| $\mathbf{D}(f)$ | Diagonal channel gain/phase correction matrix. |
| $g_n(f)$, $\psi_n(f)$ | Measured gain and phase offset of channel $n$. |
| $\mathbf{T}(\theta,\phi,f)$ | Installed-platform manifold transformation. |
| $\hat{\theta},\hat{\phi}$ | Estimated azimuth and elevation. |
| $\mathbf{p}_i$, $\mathbf{v}_i$ | Position and velocity of sensor $i$. |
| $\mathbf{R}_i$ | Attitude/heading rotation from sensor-local coordinates to global coordinates. |
| $\mathbf{u}_i$ | Global line-of-bearing unit vector from sensor $i$ to the emitter. |
| $\rho_i$ | Unknown range parameter along the line of bearing from sensor $i$. |
| $\mathbf{I}$ | Identity matrix of the geolocation state dimension. |
| $\tau_{ij}$, $\nu_{ij}$ | Time difference of arrival (TDOA) and frequency difference of arrival (FDOA) measurements between sensors $i$ and $j$. |
| $\mathbf{q}_i$ | Unit range vector from sensor $i$ to the candidate emitter position. |
| $b^{(t)}_{ij}$, $b^{(f)}_{ij}$ | Residual time and frequency reference biases for sensor pair $(i,j)$. |
| $\epsilon^{(t)}_{ij}$, $\epsilon^{(f)}_{ij}$ | TDOA and FDOA measurement noise terms. |

## I. Introduction

Direction finding (DF) gives the bearing from a receiver to an emitter. In an electronic warfare (EW) support system, this bearing helps identify, track, and locate hostile or unknown RF sources without transmitting. A single bearing normally gives a line of bearing rather than a unique position. Emitter location is normally estimated by intersecting bearings from separated sensors, by using successive bearings from a moving sensor, or by fusing AOA with time difference of arrival (TDOA) and frequency difference of arrival (FDOA) measurements [1]. The resulting location accuracy depends on bearing error, sensor geometry, timing/frequency references, and the quality of the sensor-position metadata.

CI/VM is primarily a phase-based AOA method, although many implementations also use relative amplitude [1]. It measures how the same signal arrives at several coherent antenna channels and compares the measured vector with stored reference vectors. The reference set is the array manifold. If the manifold is well calibrated, it can include real antenna coupling, receiver mismatch, radome effects, polarization response, and platform scattering [2], [5]. This is the main reason CI/VM is more practical than a simple phase-equation solution on many fielded platforms.

## II. Operating Principle

A CI/VM receiver samples the incoming signal at multiple antenna elements. After coherent down-conversion and I/Q sampling, the processor forms a measured vector containing relative phase and, where useful, relative amplitude. For each frequency bin, this vector is compared with the calibrated manifold entries for possible azimuth and, when the array and manifold support it, elevation angles. Many terrestrial systems report azimuth only; elevation should be claimed only when the installed array geometry and calibration support it.

![**Fig. 1.** CI/VM processing chain. The measured vector is compared with calibrated reference data to estimate bearing.](diagrams/ci_processing_chain.svg)

For an $N$-channel coherent receiver, the measured complex snapshot at frequency $f$ is

$$
\mathbf{y}(f)=
\begin{bmatrix}
y_1(f) & y_2(f) & \cdots & y_N(f)
\end{bmatrix}^{T}\in\mathbb{C}^{N}.
$$

The stored manifold entry for a trial arrival direction is

$$
\mathbf{a}(\theta,\phi,f)=
\begin{bmatrix}
 a_1(\theta,\phi,f) & a_2(\theta,\phi,f) & \cdots & a_N(\theta,\phi,f)
\end{bmatrix}^{T}.
$$

For a simple free-space reference, define the local look vector as

$$
\mathbf{s}(\theta,\phi)=
\begin{bmatrix}
\cos\phi\cos\theta & \cos\phi\sin\theta & \sin\phi
\end{bmatrix}^{T}.
$$

Before platform-specific corrections, the $n$th element response can be written as

$$
a_n^{\mathrm{ideal}}(\theta,\phi,f)=\exp\left[-j\frac{2\pi f}{c}\,\mathbf{r}_n^{T}\mathbf{s}(\theta,\phi)\right],
$$

where $\mathbf{s}(\theta,\phi)$ points from the sensor phase center toward the emitter and the incident plane wave propagates toward the sensor along $-\mathbf{s}$. This sign convention assumes a complex baseband reference proportional to $e^{j2\pi ft}$; the calibration and live processing must use the same convention. In fielded CI/VM systems, this ideal expression is normally replaced by, or embedded inside, a calibrated manifold that includes the installed platform.

A common normalized correlation score is

$$
C(\theta,\phi,f)=\frac{\left|\mathbf{y}^{H}(f)\mathbf{a}(\theta,\phi,f)\right|}
{\lVert\mathbf{y}(f)\rVert_2\,\lVert\mathbf{a}(\theta,\phi,f)\rVert_2},\qquad 0\le C\le 1.
$$

The estimated bearing is the angle pair with the largest score over the search grid $\Omega$:

$$
(\hat{\theta},\hat{\phi})=\operatorname*{arg\,max}_{(\theta,\phi)\in\Omega}\ C(\theta,\phi,f).
$$

For a wideband or channelized receiver, scores from multiple frequency bins $\mathcal{K}$ can be combined as

$$
J(\theta,\phi)=\sum_{k\in\mathcal{K}} w_k\,C^2(\theta,\phi,f_k),\qquad
(\hat{\theta},\hat{\phi})=\operatorname*{arg\,max}_{(\theta,\phi)\in\Omega}J(\theta,\phi),
$$

where $w_k$ is a confidence or signal-to-noise-ratio (SNR)-based weight for frequency bin $k$. This is an incoherent score-level combination; coherent wideband processing would require delay and phase consistency across frequency. The sharpness of the peak, for example $C_{\max}-C_{\mathrm{second}}$, is also useful as a bearing-quality indicator. A high score is not proof of correctness under strong multipath or interference, but it is useful metadata for downstream fusion.

## III. Calibration and Vector Matching

The manifold may be produced by analysis, electromagnetic simulation, anechoic or outdoor range measurement, installed-platform trials, or a hybrid of these methods. For EW use, a measured or platform-specific manifold is preferred whenever possible. A purely ideal manifold often misses mutual coupling, cable and receiver mismatch, radome effects, polarization response, and platform scattering [2], [5]. If the system is to report elevation or operate over a wide band, the manifold must cover those dimensions explicitly rather than extrapolating from a narrow calibration set.

![**Fig. 2.** Vector matching concept. The processor searches the manifold and selects the entry giving the strongest match.](diagrams/vector_matching_lut.svg)

Calibration should be treated as a controlled engineering data set. It must record array geometry, frequency range, polarization condition, reference channel, phase reference plane, environmental conditions, sensor installation state, and software version. Digital receiver calibration can store correction coefficients by frequency bin. This reduces the dependence on perfectly matched analog hardware and helps compensate drift over time, but it does not remove the need for periodic verification after antenna, cable, receiver, radome, or platform changes [3].

A convenient channel-correction model is

$$
\mathbf{y}_{\mathrm{corr}}(f)=\mathbf{D}^{-1}(f)\mathbf{y}_{\mathrm{raw}}(f),\qquad
\mathbf{D}(f)=\operatorname{diag}\left(g_1(f)e^{j\psi_1(f)},\ldots,g_N(f)e^{j\psi_N(f)}\right),
$$

where $g_n(f)$ and $\psi_n(f)$ are the measured gain and phase offsets of channel $n$. Relative phase and amplitude features may then be stored as

$$
\Delta\psi_n(f)=\operatorname{wrap}_{\pi}\!\left(\angle y_{\mathrm{corr},n}(f)-\angle y_{\mathrm{corr},1}(f)\right),\qquad
\gamma_n(f)=\frac{|y_{\mathrm{corr},n}(f)|}{|y_{\mathrm{corr},1}(f)|},\quad n=2,\ldots,N,
$$

with $\Delta\psi_1(f)=0$ and $\gamma_1(f)=1$ for the reference channel.

At the array level, a useful abstract model is

$$
\mathbf{a}_{\mathrm{cal}}(\theta,\phi,f)=\mathbf{T}(\theta,\phi,f)\,\mathbf{a}^{\mathrm{ideal}}(\theta,\phi,f),
$$

where $\mathbf{T}(\theta,\phi,f)\in\mathbb{C}^{N\times N}$ is a direction- and frequency-dependent transformation representing mutual coupling, element patterns, polarization response, radome effects, cable and receiver residuals, and platform scattering. This equation is only a model: in a practical CI/VM system, $\mathbf{a}_{\mathrm{cal}}$ is often stored directly as measured complex array responses or relative phase/amplitude entries.

Table: TABLE I — CI/VM DESIGN CONTROLS

| Control Area | Purpose | Engineering Check |
| --- | --- | --- |
| Array manifold | Stores expected phase and amplitude behavior versus angle, frequency, and supported polarization/elevation states. | Use measured data for the final platform, or prove that the model is valid over the full operating envelope. |
| Receiver coherence | Keeps channel phase and time relationships stable. | Verify common timing, local oscillator distribution, group delay, and temperature drift. |
| Frequency-bin correction | Corrects amplitude and phase mismatch across the passband. | Maintain a traceable calibration table and re-check after hardware changes. |
| Search and interpolation | Finds the best manifold match and refines between grid points. | Test peak selection, ambiguity rejection, and worst-case processing latency. |
| Configuration control | Prevents use of stale or mismatched calibration data. | Link manifold files to antenna, receiver, firmware, and platform build state. |

## IV. Multipath and Error Sources

Multipath occurs when the receiver sees both the direct signal and reflected copies. It is common over seawater, near large metal structures, and in urban areas. Multipath can bend the apparent phase front and create false bearings. Larger effective aperture and good element placement can reduce sensitivity to these distorted phase fronts, but they do not eliminate multipath [4]. A robust CI/VM design should therefore combine aperture design, high-quality calibration, bearing-quality checks, and rejection of inconsistent bearings in the command-and-control (C2) layer.

![**Fig. 3.** Multipath creates direct and reflected arrivals. Correlation and quality checks help reject weak or false bearing solutions.](diagrams/multipath_rejection.svg)

Important error sources are:

- mutual coupling between antenna elements;
- receiver channel gain, phase, and delay mismatch;
- radome and platform scattering;
- temperature and aging drift;
- low signal-to-noise ratio and interference;
- angular ambiguity when baselines are not designed carefully;
- incorrect sensor heading, attitude, or position metadata;
- stale manifold data after platform or radome changes.

For a baseline between elements $m$ and $n$, with $\mathbf{b}_{mn}=\mathbf{r}_m-\mathbf{r}_n$, the ideal phase difference $\Delta\psi_{mn}=\angle a_m-\angle a_n$ is

$$
\Delta\psi_{mn}(\theta,\phi,f)=\operatorname{wrap}_{\pi}\!\left(-\frac{2\pi}{\lambda}\,\mathbf{b}_{mn}^{T}\mathbf{s}(\theta,\phi)\right),\qquad \lambda=\frac{c}{f}.
$$

Ambiguity occurs when two different directions produce nearly indistinguishable manifold vectors. In a form aligned with the normalized correlation score, two candidate directions are ambiguous when

$$
\frac{\left|\mathbf{a}^{H}(\theta_1,\phi_1,f)\mathbf{a}(\theta_2,\phi_2,f)\right|}
{\lVert\mathbf{a}(\theta_1,\phi_1,f)\rVert_2\,\lVert\mathbf{a}(\theta_2,\phi_2,f)\rVert_2}\approx 1.
$$

A compact multipath signal model is

$$
\mathbf{y}(f)=\beta_0\mathbf{a}(\theta_0,\phi_0,f)+\sum_{\ell=1}^{L}\beta_{\ell}\mathbf{a}(\theta_{\ell},\phi_{\ell},f)+\mathbf{n}(f),
$$

where the $\beta_0$ term is the direct path, the $\beta_{\ell}$ terms are reflected paths, and $\mathbf{n}(f)$ is receiver noise plus interference. Multipath-resolving correlation processing can improve operation when direct and reflected signals are both present [4]. Such methods increase processing complexity and must be tested with realistic propagation data, not only with clean laboratory signals.

## V. Comparison with Other DF Methods

CI/VM should not be selected only by advertised accuracy [1]. The correct choice depends on signal type, platform size, calibration feasibility, processing budget, and whether the system must geolocate alone or as part of a network.

Table: TABLE II — DF METHOD COMPARISON

| Method | Best Use | Main Limitation | Procurement Note |
| --- | --- | --- | --- |
| Amplitude / Watson-Watt | Fast bearing, low cost, HF and simple installations. | Pattern circularity, site errors, and 180-degree ambiguity handling can dominate. | Use for cueing or where fine AOA/elevation is not required. |
| Phase interferometry | Instantaneous AOA with lower processing load. | Sensitive to baseline ambiguity, coupling, and platform errors if not calibrated. | Needs careful baseline, reference-channel, and ambiguity design. |
| CI/VM | High-quality single-site AOA when calibration can be maintained. | Performance depends strongly on manifold quality and processing search. | Evaluate calibration evidence before accepting accuracy claims. |
| Pseudo-Doppler | Small, low-cost receivers where moderate accuracy is acceptable. | Needs signal persistence during antenna switching. | Suitable for size, weight, and power (SWaP)-constrained roles, not for every low-probability-of-intercept (LPI) case. |
| TDOA / FDOA | Network geolocation; TDOA is strongest with wideband or well-correlated signals, while FDOA benefits from useful sensor/emitter motion. | Requires synchronized separated sensors, frequency stability, accurate sensor position/velocity metadata, and data links. | Use with AOA for robust emitter location; unambiguous TDOA-only 2-D fixes normally require at least three simultaneous stations unless aided by AOA or constraints. |
| Multiple Signal Classification (MUSIC) / Estimation of Signal Parameters via Rotational Invariance Technique (ESPRIT) | High-resolution multi-source estimation when snapshot support and source assumptions are satisfied. | Needs accurate manifold knowledge, source-number handling, covariance estimation, and mitigation for coherent multipath. | Use where processing budget, calibration quality, and data support are sufficient. |

## VI. EW System Architecture

A practical EW DF architecture should combine local AOA with networked measurements when the mission and communications links permit. CI/VM can provide fast bearing from each platform. TDOA and FDOA can add time and Doppler geometry from separated receivers, especially when the signal bandwidth, sensor motion, and timing/frequency references support those measurements. A C2 fusion layer should handle track association, sensor confidence, terrain constraints, and repeated observations.

A single AOA measurement from sensor $i$ defines a line of bearing

$$
\mathbf{x}=\mathbf{p}_i+\rho_i\mathbf{u}_i,\qquad \rho_i>0,
$$

where $\mathbf{p}_i$ is the sensor position, $\mathbf{x}$ is the emitter position, and $\mathbf{u}_i=\mathbf{R}_i\mathbf{s}(\hat{\theta}_i,\hat{\phi}_i)$ is the attitude-corrected global line-of-bearing unit vector. For azimuth-only bearings use a two-dimensional state, and for azimuth/elevation bearings use a three-dimensional state. With several sensors, a weighted least-squares geolocation estimate can be written as

$$
\hat{\mathbf{x}}=\operatorname*{arg\,min}_{\mathbf{x}}\sum_i \eta_i\left\lVert\left(\mathbf{I}-\mathbf{u}_i\mathbf{u}_i^{T}\right)(\mathbf{x}-\mathbf{p}_i)\right\rVert_2^2,
$$

where $\mathbf{x},\mathbf{p}_i\in\mathbb{R}^{d}$, $\mathbf{I}$ is the $d\times d$ identity matrix, $\lVert\mathbf{u}_i\rVert_2=1$, and $\eta_i$ is a bearing-quality weight, often derived from correlation score, SNR, calibration state, and recent validation data. A TDOA measurement between sensors $i$ and $j$ adds the constraint

$$
\tau_{ij}=t_i-t_j=\frac{\lVert\mathbf{x}-\mathbf{p}_i\rVert_2-\lVert\mathbf{x}-\mathbf{p}_j\rVert_2}{c}+b^{(t)}_{ij}+\epsilon^{(t)}_{ij},
$$

where $t_i-t_j$ defines the TDOA sign convention, $b^{(t)}_{ij}$ represents residual clock bias, and $\epsilon^{(t)}_{ij}$ represents measurement noise. For a stationary emitter with carrier frequency $f_0$, an FDOA measurement $\nu_{ij}=\nu_i-\nu_j$ may be approximated as

$$
\nu_{ij}\approx\frac{f_0}{c}\left(\mathbf{v}_i^{T}\mathbf{q}_i-\mathbf{v}_j^{T}\mathbf{q}_j\right)+b^{(f)}_{ij}+\epsilon^{(f)}_{ij},\qquad
\mathbf{q}_i=\frac{\mathbf{x}-\mathbf{p}_i}{\lVert\mathbf{x}-\mathbf{p}_i\rVert_2},
$$

where $b^{(f)}_{ij}$ represents residual frequency-reference bias. Moving-emitter cases require the emitter velocity to be included in the state vector or otherwise constrained. TDOA/FDOA improves location only when timing, frequency stability, sensor ephemeris, and network geometry are adequate.

![**Fig. 4.** Networked architecture. Local CI/VM bearings are fused with time and frequency measurements to improve emitter tracks.](diagrams/hybrid_geolocation.svg)

For airborne and naval platforms, integration is often harder than the core algorithm. The antenna location, radome, nearby structures, cable routing, thermal environment, and maintenance access all affect real accuracy. For ground and manpack systems, SWaP and urban multipath normally dominate. The architecture should therefore be modular, digital, and testable at the receiver-channel and system levels.

## VII. Test and Procurement Guidance

Acceptance testing should prove performance in the conditions in which the system will be used. A small set of clean range tests is not enough for an EW program intended for dense and contested spectrum. Test reports should separate sensor-internal errors from truth-source uncertainty, global positioning system/inertial navigation system (GPS/INS)/heading uncertainty, and propagation effects.

For $M$ known-source trials, angular error statistics can be stated in a traceable form as

$$
e_{\theta,m}=\operatorname{wrap}_{\pi}(\hat{\theta}_m-\theta_m),\qquad
\mathrm{RMSE}_{\theta}=\sqrt{\frac{1}{M}\sum_{m=1}^{M}e_{\theta,m}^{2}},
$$

with an analogous expression for elevation error $e_{\phi,m}$ when elevation is claimed. For combined azimuth/elevation evaluation, report both component errors and a vector angular separation. A useful robustness measure is the empirical 95th-percentile bearing error,

$$
P_{95,\theta}=\operatorname{percentile}_{95}\left(|e_{\theta,1}|,|e_{\theta,2}|,\ldots,|e_{\theta,M}|\right).
$$

Table: TABLE III — ACCEPTANCE CHECKLIST

| Item | Required Evidence | Why It Matters |
| --- | --- | --- |
| Calibration data pack | Manifold source, date, reference plane, polarization/elevation coverage, uncertainty, and configuration ID. | Accuracy cannot be trusted without traceable calibration. |
| Channel health test | Gain, phase, delay, and noise measurements across frequency and temperature. | Small channel errors directly affect bearing. |
| Ambiguity test | Known-source runs across the full azimuth and elevation field. | Confirms that false peaks are rejected. |
| Multipath test | Trials over representative sea, ground, or urban reflection conditions. | Validates behavior outside clean laboratory geometry. |
| Latency and throughput | Measured processing time for expected bandwidth and emitter density. | EW support requires timely bearings. |
| C2 interface | Message format, bearing quality field, time stamp, frequency reference, and sensor position/velocity/attitude accuracy. | Fusion depends on trusted metadata. |
| I/Q recording | Controlled storage of selected raw and channelized data with calibration IDs. | Supports re-test, threat-library update, and algorithm improvement. |
| Truth reference | Known emitter position, antenna height, polarization, timing, frequency, and uncertainty budget. | Prevents confusing test-range truth error with DF-system error. |

## VIII. Conclusion

CI/VM is a strong AOA method when the array manifold is accurate, receiver channels are coherent, and platform effects are included in calibration. Its main strength is not only mathematical correlation; it is the ability to compare live measurements with a realistic reference model of the installed system. Its main weakness is the same dependency: if the manifold, timing, orientation, or installation metadata are wrong, the correlation peak can be precise but biased.

For EW programs, CI/VM should normally be used as the local bearing backbone and fused with TDOA/FDOA where signal characteristics and network geometry permit. The highest program risk is weak calibration evidence. The second risk is accepting laboratory accuracy as operational accuracy. The recommended approach is to procure and accept the antenna, receiver, processing, calibration data, navigation/heading inputs, and C2 interface as one tested system.

## References

[1] Rohde & Schwarz, *Fundamentals of Direction Finding and Radiolocation*, Knowledge+ technology fundamentals page, accessed 25 June 2026.

[2] K. A. Struckman, *Correlation Interferometer Geolocation*, US Patent US7233285B2, published 19 June 2007.

[3] S. Tkalcevic, *Signal Direction Finding Processor Using Fast Fourier Transforms for Receiver Matching*, US Patent US5056051A, published 8 October 1991.

[4] K. A. Struckman and R. T. Martel, *Multipath Resolving Correlation Interferometer Direction Finding*, US Patent US7436351B2, published 14 October 2008.

[5] A. M. Elbir, "Calibration of directional mutual coupling for antenna arrays," *Digital Signal Processing*, vol. 69, pp. 117--126, 2017, doi: 10.1016/j.dsp.2017.06.021.

