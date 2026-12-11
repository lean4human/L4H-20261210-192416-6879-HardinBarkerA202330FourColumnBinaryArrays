-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA202330

open D5.S3.Combinatorics.TraceAvoidingArrays in
theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, a202330GeneratingSeries, a202330Count,
    a202330Valid, a202330Horizontal, a202330Bit,
    HardinA202330.claim, HardinA202330.generatingSeries, HardinA202330.count,
    HardinA202330.valid, HardinA202330.horizontal, HardinA202330.bit]
    using HardinA202330.result
