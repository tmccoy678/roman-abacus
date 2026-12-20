# MATLAB compatibility

- First checked run: December 19, 2026.
- Host: Taylor's Mac Studio.
- MATLAB bundle: `/Applications/MATLAB_R2026a.app`.
- Result: complete green run; exact report and three figures generated under
  `output/`.

Taylor's 2026 MacBook Pro preserves separate MATLAB A/B installations from the
December 18 grooming pass. This candidate uses ordinary base-MATLAB geometry,
graphs, plotting, and file output. It is intended to remain source-compatible
with both preserved Pro releases; no Pro run has yet been claimed.

The executable bundle name is host-local. Resolve the installed MATLAB bundle
before invoking `-batch`; do not hard-code the Studio's R2026a path into the
mathematical source.
