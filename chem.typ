#import "@preview/michem:0.1.0" as michem

#michem.reaction-route(
  michem.reaction-stage("substrates",
    michem.compound("CC(=O)c1ccc(Br)cc1", name: [*1*]),
    michem.compound("OB(O)c1ccccc1", name: [*2*]),
  ),
  michem.reaction-stage("biaryl",
    michem.compound("CC(=O)c1ccc(-c2ccccc2)cc1",
      name: [*3*],
      highlights: ((bonds: ((6, 7),), color: rgb("#88c7a880")),),
    ),
  ),
  steps: (michem.reaction-step("substrates", "biaryl",
    above: [Pd(OAc)₂ / metformin],
    below: [K₂CO₃, H₂O, 100 °C],
  ),),
)