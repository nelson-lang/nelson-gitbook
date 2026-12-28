#import "nelson_help.typ": *

= NFlow FMI import

The NFlow FMI module imports Functional Mock-up Units (FMUs) that follow the FMI 3.0 standard and runs them as Co-Simulation or Model Exchange components.

 NFlow is currently released as #strong[1.0.0-beta.1];: it is functional and tested, but details of its interfaces and file format may still evolve based on feedback.

 It reads the model description of an FMU, exposes its variables and interfaces, and either drives a fixed-step Co-Simulation (the FMU owns its solver) or integrates a Model Exchange FMU with NFlow's own solver, recording the FMU outputs over time.

 Functions accept either a #strong[.fmu]; archive or an already-extracted FMU directory. Archives are unpacked with a ZIP-slip-hardened extractor into a temporary directory that is removed automatically.

 The same import also backs two blocks in the NFlow editor (category #strong[FMI];): an #strong[FMU (CS)]; block (Co-Simulation) and an #strong[FMU (ME)]; block (Model Exchange, whose continuous states join the diagram's global solver). Drop a block, click #strong[Browse FMU...]; to pick a #strong[.fmu];, and its input and output ports are configured automatically from the model description. Ready-to-open demo diagrams for several reference FMUs (VanDerPol, BouncingBall, Dahlquist, StateSpace, Feedthrough) ship in the module #strong[examples]; directory.

 
#table(
  columns: 2,
  table.header([Area], [Main entries], ),
  [Model description], [#strong[NFlow.fmi.info];], 
  [Co-Simulation], [#strong[NFlow.fmi.coSimulate];], 
  [Model Exchange], [#strong[NFlow.fmi.modelExchange];], 
  [Modelica bridge], [#strong[NFlow.modelica.info];, #strong[NFlow.modelica.configure];, #strong[NFlow.modelica.toFmu];], 
  [FMU import assistant], [#strong[NFlow.fmi.toBlock];], 
  [Building from sources], [#strong[NFlow.fmi.build];], 
)
 The #strong[FMU import assistant]; (#strong[NFlow.fmi.toBlock];) turns any FMU into a native-looking nflow block -- input and output ports from the model description, parameters, and the FMU icon -- ready to drop into a library. It pairs with the Modelica bridge: #strong[NFlow.modelica.toFmu]; produces an FMU, #strong[NFlow.fmi.toBlock]; wraps it as a block.

 The #strong[Modelica bridge]; lets an nflow model include a #strong[modelica]; block that references a Modelica model. At simulation time the model is compiled to an FMU with a user-installed #strong[OpenModelica]; and imported through the FMI path above, so physical (acausal) Modelica models simulate alongside ordinary blocks. #strong[NFlow.modelica.info]; and #strong[NFlow.modelica.configure]; report and select the OpenModelica used; #strong[NFlow.modelica.toFmu]; performs the compilation. Worked examples (RC, RLC, mass-spring-damper) ship in the module #strong[examples\/modelica]; directory.

 #strong[Prerequisite:]; the Modelica bridge is the only part of this module that needs an external tool. OpenModelica is #strong[not bundled]; with Nelson; install it yourself (from the OpenModelica project), and make sure the install is complete enough to export FMUs -- it must provide the FMI export runtime under #strong[share\/omc\/runtime\/c\/fmi];, which a minimal install may omit. nflow auto-detects OpenModelica from, in order, a path set with #strong[NFlow.modelica.configure];, the #strong[NELSON\_OPENMODELICA\_HOME]; and #strong[OPENMODELICAHOME]; environment variables, the standard install directories, then #strong[PATH];. Run #strong[NFlow.modelica.info]; to check whether a usable OpenModelica is found. The rest of the module (FMU import, Co-Simulation, Model Exchange) needs no external tool.

== Functions

- #nlink(<nflow_fmi:NFlow.fmi.build>)[NFlow.fmi.build]: Compile the C sources of an FMU for this platform.
- #nlink(<nflow_fmi:NFlow.fmi.coSimulate>)[NFlow.fmi.coSimulate]: Run a fixed-step Co-Simulation of an FMI 2.0 or 3.0 FMU.
- #nlink(<nflow_fmi:NFlow.fmi.info>)[NFlow.fmi.info]: Read the model description of an FMI 2.0 or 3.0 FMU.
- #nlink(<nflow_fmi:NFlow.fmi.modelExchange>)[NFlow.fmi.modelExchange]: Import and integrate an FMI 2.0 or 3.0 Model Exchange FMU.
- #nlink(<nflow_fmi:NFlow.fmi.toBlock>)[NFlow.fmi.toBlock]: Turn an FMU into a native nflow block manifest.
- #nlink(<nflow_fmi:NFlow.modelica.configure>)[NFlow.modelica.configure]: Set or query the OpenModelica used by the nflow Modelica bridge.
- #nlink(<nflow_fmi:NFlow.modelica.info>)[NFlow.modelica.info]: Report the OpenModelica used by the nflow Modelica bridge.
- #nlink(<nflow_fmi:NFlow.modelica.toFmu>)[NFlow.modelica.toFmu]: Compile a Modelica model to an FMU with OpenModelica.


#nested[
#pagebreak(weak: true)
#include "NFlow.fmi.build.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.coSimulate.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.info.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.modelExchange.typ"
#pagebreak(weak: true)
#include "NFlow.fmi.toBlock.typ"
#pagebreak(weak: true)
#include "NFlow.modelica.configure.typ"
#pagebreak(weak: true)
#include "NFlow.modelica.info.typ"
#pagebreak(weak: true)
#include "NFlow.modelica.toFmu.typ"
]
