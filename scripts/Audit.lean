module

public meta import Lean.Elab.Command
import all OpaqueSets.AffineExcess
import all OpaqueSets.AffinePlanarGap
import all OpaqueSets.AffineTriangles
import all OpaqueSets.AllTriangles
import all OpaqueSets.CenteredPolytopes
import all OpaqueSets.CoareaFlat
import all OpaqueSets.CoareaImmersion
import all OpaqueSets.CoareaNormal
import all OpaqueSets.CoareaNull
import all OpaqueSets.CoareaPlane
import all OpaqueSets.CoareaSingular
import all OpaqueSets.CoareaTangent
import all OpaqueSets.CoareaTransverse
import all OpaqueSets.Cone
import all OpaqueSets.ConeBoundary
import all OpaqueSets.ConeCoordinates
import all OpaqueSets.ConeExcess
import all OpaqueSets.ConeGraph
import all OpaqueSets.ConeVolume
import all OpaqueSets.ConvexSurface
import all OpaqueSets.Defs
import all OpaqueSets.DualDiskTransport
import all OpaqueSets.EllipsoidSection
import all OpaqueSets.EquilateralInfimum
import all OpaqueSets.External.Tanaka.ChallengeDefs
import all OpaqueSets.External.Tanaka.CroftonEngine
import all OpaqueSets.External.Tanaka.CrossingLemma
import all OpaqueSets.External.Tanaka.Defs
import all OpaqueSets.External.Tanaka.EquilateralTriangle
import all OpaqueSets.External.Tanaka.TardosReduction
import all OpaqueSets.External.Tanaka.TrigBounds
import all OpaqueSets.FaceCoarea
import all OpaqueSets.FaceNormalIntegral
import all OpaqueSets.FiniteBodyGap
import all OpaqueSets.FiniteFaceCoarea
import all OpaqueSets.FiniteHaarLower
import all OpaqueSets.FiniteInfimum
import all OpaqueSets.FiniteLineCover
import all OpaqueSets.FixedBody
import all OpaqueSets.Geometry
import all OpaqueSets.HaarDiameter
import all OpaqueSets.HaarFaceIntegral
import all OpaqueSets.HaarFrame
import all OpaqueSets.HaarGauge
import all OpaqueSets.HaarLower
import all OpaqueSets.HaarProjection
import all OpaqueSets.HaarWidth
import all OpaqueSets.Infimum
import all OpaqueSets.InnerPolytopes
import all OpaqueSets.InnerSections
import all OpaqueSets.JohnCompletion
import all OpaqueSets.JohnEnclosure
import all OpaqueSets.JohnSpike
import all OpaqueSets.JonesStrict
import all OpaqueSets.MinorMoment
import all OpaqueSets.NearTriangle
import all OpaqueSets.NormalizedBodies
import all OpaqueSets.PlanarAffineNormalization
import all OpaqueSets.PlanarCauchy
import all OpaqueSets.PlanarCauchyLimit
import all OpaqueSets.PlanarCompletion
import all OpaqueSets.PlanarContactDirections
import all OpaqueSets.PlanarContactMass
import all OpaqueSets.PlanarCrofton
import all OpaqueSets.PlanarExplicitFour
import all OpaqueSets.PlanarExterior
import all OpaqueSets.PlanarExtreme
import all OpaqueSets.PlanarFacing
import all OpaqueSets.PlanarLineSections
import all OpaqueSets.PlanarNontriangle
import all OpaqueSets.PlanarRefinement
import all OpaqueSets.PlanarSeed
import all OpaqueSets.PlanarSupport
import all OpaqueSets.PlanarTriangles
import all OpaqueSets.PlanarWidthFactor
import all OpaqueSets.PlanarWindow
import all OpaqueSets.PolygonTransport
import all OpaqueSets.PolytopeBoundary
import all OpaqueSets.PolytopeLimit
import all OpaqueSets.PrescribedCone
import all OpaqueSets.PrismBarrier
import all OpaqueSets.PrismCost
import all OpaqueSets.QuantitativeFour
import all OpaqueSets.QuantitativeSupport
import all OpaqueSets.RadialProfile
import all OpaqueSets.RectangleSections
import all OpaqueSets.RectifiableCritical
import all OpaqueSets.RectifiableCubes
import all OpaqueSets.RectifiableGraphs
import all OpaqueSets.RectifiablePrisms
import all OpaqueSets.Reduction
import all OpaqueSets.Scalar
import all OpaqueSets.SectionFrontier
import all OpaqueSets.SharpJones
import all OpaqueSets.SharpUpper
import all OpaqueSets.Slicing
import all OpaqueSets.TriangleTransport
import all OpaqueSets.Uniform
import all Palomar.Solution

/-! Check every project declaration, including private declarations and the Solution,
for dependencies on axioms outside Lean's standard logic. -/

open Lean Elab Command

elab "#audit" : command => do
  let env ← getEnv
  let allowed := [``propext, ``Classical.choice, ``Quot.sound]
  for name in env.header.moduleNames, data in env.header.moduleData do
    if (`OpaqueSets).isPrefixOf name || name == `Palomar.Solution then
      for decl in data.constNames do
        let axioms ← liftCoreM <| collectAxioms decl
        for axiomName in axioms do
          unless allowed.contains axiomName do
            logError m!"{decl} depends on {axiomName}"

#audit
