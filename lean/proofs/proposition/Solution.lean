-- trureturing-ref: 338f2bbc502a672036225eb6ee3ff513f7b68b87
import Target
import D5.S3.Combinatorics.SpectralGraph.CazenaveRandicRadiusRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, CazenaveRandicRadius.adjEig, CazenaveRandicRadius.randic,
    D5.S3.Combinatorics.SpectralGraph.CazenaveRandicRadiusRefutation.claim,
    D5.S3.Combinatorics.SpectralGraph.CazenaveRandicSpectralBound.adjEig,
    D5.S3.Combinatorics.SpectralGraph.CazenaveRandicSpectralBound.randic] using
    D5.S3.Combinatorics.SpectralGraph.CazenaveRandicRadiusRefutation.result
